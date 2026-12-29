import { act } from 'react';
import { createRoot, type Root } from 'react-dom/client';
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';
import { useProofStore, useUIStore } from '../../../store';
import type { TacticNodeData } from '../../../store/types';
import { setApplyTacticCallback } from '../../../utils/tactic-callback';
import { TacticDetailPanel } from '../TacticDetailPanel';

let root: Root;
let container: HTMLDivElement;
const apply = vi.fn(async () => {});

function show(data: Partial<TacticNodeData>): string {
  let id = '';
  act(() => {
    id = useProofStore.getState().addTacticNode(
      {
        kind: 'tactic',
        tacticType: 'exact',
        displayName: 'exact',
        parameters: {},
        status: 'error',
        connectedGoalId: 'goal_0',
        ...data,
      },
      { x: 0, y: 0 },
    );
    useUIStore.getState().selectNode(id);
  });
  return id;
}

const button = (label: string) =>
  [...container.querySelectorAll('button')].find((b) => b.textContent?.trim() === label);

beforeEach(() => {
  vi.stubGlobal('IS_REACT_ACT_ENVIRONMENT', true);
  vi.useFakeTimers();
  apply.mockClear();
  setApplyTacticCallback(apply);
  useProofStore.getState().reset();
  container = document.createElement('div');
  // A form submits only while it is in the page.
  document.body.append(container);
  root = createRoot(container);
  act(() => root.render(<TacticDetailPanel />));
});

afterEach(() => {
  act(() => root.unmount());
  container.remove();
  setApplyTacticCallback(null);
  useUIStore.getState().selectNode(null);
  useProofStore.getState().reset();
  vi.useRealTimers();
  vi.unstubAllGlobals();
});

describe('TacticDetailPanel', () => {
  it.each(['exact', 'exists', 'rewrite'] as const)('applies a failed %s again', async (tacticType) => {
    const tacticNodeId = show({ tacticType, parameters: { expression: '(same n)' } });
    await act(async () => {
      button('Apply')!.click();
      await vi.runAllTimersAsync();
    });
    expect(apply).toHaveBeenCalledExactlyOnceWith({
      goalId: 'goal_0', tacticType, params: { expression: '(same n)' }, tacticNodeId,
    });
  });

  it('applies the chosen lemma as the expression', async () => {
    act(() => {
      useProofStore.getState().addLemmaNode(
        { kind: 'lemma', name: 'my-lemma', type: 'Nat', source: 'proven' }, { x: 0, y: 0 },
      );
    });
    const tacticNodeId = show({ tacticType: 'apply' });
    await act(async () => {
      const select = container.querySelector('select')!;
      select.value = 'my-lemma';
      select.dispatchEvent(new Event('change', { bubbles: true }));
      await vi.runAllTimersAsync();
    });
    expect(apply).toHaveBeenCalledExactlyOnceWith({
      goalId: 'goal_0', tacticType: 'apply', params: { expression: 'my-lemma' }, tacticNodeId,
    });
    expect(container.querySelector('select')!.value).toBe('my-lemma');
  });

  it('only shows the parameters of an applied tactic', () => {
    show({ status: 'applied', parameters: { expression: 'n' } });
    expect(container.querySelector('dd')!.textContent).toBe('n');
    expect(container.querySelector('input')).toBeNull();
    expect(button('Apply')).toBeUndefined();
  });
});
