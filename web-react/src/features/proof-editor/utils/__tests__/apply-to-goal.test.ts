import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';
import { useProofStore, useUIStore } from '../../store';
import type { GoalNodeData } from '../../store/types';
import { applyTacticToGoal, applyTheoremToGoal, targetGoalId } from '../apply-to-goal';
import { setApplyTacticCallback } from '../tactic-callback';

const apply = vi.fn(async () => {});

function addGoal(status: GoalNodeData['status'], goalType = '(= Nat n n)'): string {
  return useProofStore.getState().addGoalNode({ kind: 'goal', goalType, context: [], status }, { x: 0, y: 0 });
}

const pending = () => useUIStore.getState().pendingTactic;

beforeEach(() => {
  vi.useFakeTimers();
  apply.mockClear();
  setApplyTacticCallback(apply);
  useProofStore.getState().reset();
  useUIStore.setState({ selectedNodeId: null, pendingTactic: null });
});

afterEach(() => {
  setApplyTacticCallback(null);
  useProofStore.getState().reset();
  vi.useRealTimers();
});

describe('targetGoalId', () => {
  it('prefers the selected goal, but only while it is open', () => {
    const refined = addGoal('refined');
    const open = addGoal('pending');
    const current = addGoal('in-progress');
    expect(targetGoalId()).toBe(current);
    useUIStore.getState().selectNode(open);
    expect(targetGoalId()).toBe(open);
    useUIStore.getState().selectNode(refined);
    expect(targetGoalId()).toBe(current);
  });

  it('is null once every goal is proved', () => {
    addGoal('completed');
    expect(targetGoalId()).toBeNull();
  });
});

it('applies a tactic at once unless it needs an argument', async () => {
  const goalId = addGoal('pending');
  applyTacticToGoal(goalId, 'elimNat');
  await vi.runAllTimersAsync();
  expect(pending()).toEqual({ goalId, tacticType: 'elimNat' });
  expect(apply).not.toHaveBeenCalled();

  applyTacticToGoal(goalId, 'intro');
  await vi.runAllTimersAsync();
  expect(apply).toHaveBeenCalledExactlyOnceWith(expect.objectContaining({ goalId, tacticType: 'intro', params: {} }));
});

describe('applyTheoremToGoal', () => {
  const type = '(Π (n Nat) (= Nat n n))';

  it('asks for the arguments of a theorem that takes some', () => {
    const goalId = addGoal('pending');
    applyTheoremToGoal(goalId, 'self-eq', type);
    expect(pending()).toEqual({ goalId, tacticType: 'exact', argument: '(self-eq )' });
  });

  it.each([['a theorem of the type of the goal', type, type], ['a theorem without arguments', '(= Nat 0 0)', '(= Nat zero zero)']])(
    'applies %s as it stands', async (_name, theoremType, goalType) => {
      const goalId = addGoal('pending', goalType);
      applyTheoremToGoal(goalId, 'thm', theoremType);
      await vi.runAllTimersAsync();
      expect(pending()).toBeNull();
      expect(apply).toHaveBeenCalledExactlyOnceWith(
        expect.objectContaining({ goalId, tacticType: 'exact', params: { expression: 'thm' } }),
      );
    });
});
