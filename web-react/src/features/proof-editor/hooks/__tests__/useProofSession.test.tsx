import { act } from 'react';
import { createRoot, type Root } from 'react-dom/client';
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';
import type { ApplyTacticResponse, ProofTree } from '@pie/protocol';
import {
  useExampleStore,
  useGoalDescriptionStore,
  useHintStore,
  useProofStore,
  useUIStore,
} from '../../store';
import { useProofSession } from '../useProofSession';

const worker = vi.hoisted(() => ({
  startSession: vi.fn(),
  applyTactic: vi.fn(),
  closeSession: vi.fn(),
}));
vi.mock('@/shared/lib/worker-client', () => ({ proofWorker: worker }));

const SOURCE = '(claim even-or-odd Nat)\n(define-tactically even-or-odd ((exact 0)))\n(claim even Nat)\n';

function tree(isComplete: boolean): ProofTree {
  return {
    root: {
      goal: { id: 'goal_0', type: 'Nat', context: [], isComplete, isCurrent: !isComplete },
      children: [],
      completedBy: isComplete
        ? { tacticType: 'exact', params: { expression: '1' }, displayString: 'exact 1' }
        : undefined,
    },
    isComplete,
    currentGoalId: isComplete ? null : 'goal_0',
  };
}

let root: Root;
let session: ReturnType<typeof useProofSession>;

function Harness() {
  session = useProofSession();
  return null;
}

async function start(sessionId: string, claimName = 'even') {
  worker.startSession.mockResolvedValueOnce({
    sessionId,
    proofTree: tree(false),
    globalContext: { definitions: [], theorems: [] },
    claimType: 'Nat',
  });
  await act(() => session.startSession(SOURCE, claimName));
}

beforeEach(() => {
  vi.stubGlobal('IS_REACT_ACT_ENVIRONMENT', true);
  vi.resetAllMocks();
  useProofStore.getState().reset();
  useExampleStore.getState().setExampleSource(SOURCE);
  root = createRoot(document.createElement('div'));
  act(() => root.render(<Harness />));
});

afterEach(() => {
  act(() => root.unmount());
  useProofStore.getState().reset();
  vi.unstubAllGlobals();
});

describe('startSession', () => {
  it('drops what belongs to the goals of the previous proof, and closes it', async () => {
    await start('s1');
    expect(worker.closeSession).not.toHaveBeenCalled();
    useHintStore.getState().requestHint('goal_0');
    useGoalDescriptionStore.getState().setDescription('goal_0', 'a number');
    useUIStore.getState().selectNode('goal_0');

    await start('s2');
    expect(useHintStore.getState().goalHints.size).toBe(0);
    expect(useGoalDescriptionStore.getState().descriptions.size).toBe(0);
    expect(useUIStore.getState().selectedNodeId).toBeNull();
    expect(worker.closeSession).toHaveBeenCalledExactlyOnceWith('s1');
  });

  it('reports a failure and keeps the proof in progress', async () => {
    await start('s1');
    worker.startSession.mockRejectedValueOnce(new Error('Definition error: no'));
    await act(() => session.startSession(SOURCE, 'even'));
    expect(session).toMatchObject({ error: 'Definition error: no', isLoading: false, sessionId: 's1' });

    act(() => session.clearError());
    expect(session.error).toBeNull();
  });
});

describe('applyTactic', () => {
  it('writes a finished proof after its own claim only', async () => {
    await start('s1');
    worker.applyTactic.mockResolvedValueOnce({ success: true, proofTree: tree(true) });
    await act(() => session.applyTactic('goal_0', 'exact', { expression: '1' }));

    const source = useExampleStore.getState().exampleSource!;
    expect(source.startsWith(SOURCE.trimEnd())).toBe(true);
    expect(source).toContain('(define-tactically even\n');
    expect(useProofStore.getState().isComplete).toBe(true);
  });

  it('ignores an answer that arrives after another proof started', async () => {
    await start('s1');
    let answer!: (response: ApplyTacticResponse) => void;
    worker.applyTactic.mockReturnValueOnce(new Promise((resolve) => { answer = resolve; }));
    const pending = session.applyTactic('goal_0', 'exact', { expression: '1' });

    await start('s2', 'even-or-odd');
    answer({ success: true, proofTree: tree(true) });
    expect(await pending).toBeNull();
    expect(useProofStore.getState()).toMatchObject({ sessionId: 's2', isComplete: false });
    expect(useExampleStore.getState().exampleSource).toBe(SOURCE);
  });
});
