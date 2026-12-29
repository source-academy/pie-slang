import type { GeneralLlmAccess } from "@pie/solver/deepseek-client";
import { useGoalDescriptionStore, useProofStore } from "../store";
import type { GoalNodeData } from "../store/types";
import { describeGoalBrowser } from "./describeGoalBrowser";

/**
 * Fetches the plain-English text of a goal into goal-description-store.
 *
 * The answer is stored even if the asking component is gone, or the goal's
 * entry would load forever. Only a new proof discards it: that clears the store,
 * and its goals reuse the same IDs.
 */
export async function fetchGoalDescription(
  goalId: string,
  goal: Pick<GoalNodeData, "goalType" | "context">,
  generalLlm: GeneralLlmAccess,
): Promise<void> {
  const { setLoading, setDescription, setError } = useGoalDescriptionStore.getState();
  const { sessionId } = useProofStore.getState();
  const isCurrent = () => useProofStore.getState().sessionId === sessionId;

  setLoading(goalId);
  try {
    const context = goal.context.map(({ name, type }) => ({ name, type }));
    const text = await describeGoalBrowser(goal.goalType, context, generalLlm);
    if (isCurrent()) setDescription(goalId, text);
  } catch (e) {
    if (isCurrent()) setError(goalId, e instanceof Error ? e.message : String(e));
  }
}
