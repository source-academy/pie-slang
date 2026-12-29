import type { GoalNodeData } from '../store/types';

type GoalStatus = GoalNodeData['status'];

export const GOAL_STATUS_LABELS: Record<GoalStatus, string> = {
  pending: 'open',
  'in-progress': 'current',
  refined: 'in progress',
  completed: 'proved',
  todo: 'todo',
};

/** Whether the goal still waits for a tactic. */
export function acceptsTactic(status: GoalStatus): boolean {
  return status === 'pending' || status === 'in-progress';
}
