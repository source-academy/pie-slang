import { TACTIC_REQUIREMENTS, type TacticType } from '@pie/protocol';
import { useProofStore } from '../store/proof-store';
import { useUIStore } from '../store/ui-store';
import type { GoalNode } from '../store/types';
import { acceptsTactic } from './goal-status';
import { applyTactic } from './tactic-callback';

/** The goal a click in a side panel acts on: the selected one if it is open, else the current one. */
export function targetGoalId(): string | null {
  const { nodes } = useProofStore.getState();
  const { selectedNodeId } = useUIStore.getState();
  const open = nodes.filter((n): n is GoalNode => n.type === 'goal' && acceptsTactic(n.data.status));
  const target =
    open.find((n) => n.id === selectedNodeId) ??
    open.find((n) => n.data.status === 'in-progress') ??
    open[0];
  return target?.id ?? null;
}

/** Applies the tactic, or first asks on the goal for the argument it needs. */
export function applyTacticToGoal(goalId: string, tacticType: TacticType): void {
  const { variableName, expression } = TACTIC_REQUIREMENTS[tacticType];
  if (variableName || expression) {
    useUIStore.getState().setPendingTactic({ goalId, tacticType });
  } else {
    void applyTactic(goalId, tacticType, {});
  }
}

/**
 * Proves the goal with a theorem of the source. A theorem that takes arguments
 * proves only a goal of its own type as it stands; for another goal, ask for the arguments.
 */
export function applyTheoremToGoal(goalId: string, name: string, type: string): void {
  const goal = useProofStore.getState().nodes.find((n) => n.id === goalId);
  const takesArguments = /^\((Π|Pi|→|->)\s/.test(type);
  if (takesArguments && goal?.type === 'goal' && goal.data.goalType !== type) {
    useUIStore.getState().setPendingTactic({ goalId, tacticType: 'exact', argument: `(${name} )` });
  } else {
    void applyTactic(goalId, 'exact', { expression: name });
  }
}
