import { useCallback, useRef } from 'react';
import { nanoid } from 'nanoid';
import { proofWorker } from '@/shared/lib/worker-client';
import { useHintStore, useProofStore } from '../store';
import type { HintLevel, TacticType } from '@pie/protocol';
import { TACTIC_REQUIREMENTS } from '@pie/protocol';
import type { ProofNode } from '../store/types';
import { getTactic } from '../data/tactics';
import type { GhostNode } from '../store/hint-store';
import { applyTactic as triggerApplyTactic } from '../utils/tactic-callback';

/** Where a tactic or hint goes below a goal, whose height depends on what it shows. */
function belowGoal(goal: ProofNode) {
  return { x: goal.position.x, y: goal.position.y + (goal.measured?.height ?? 130) + 44 };
}

/**
 * Hook for managing the hint system
 *
 * Handles:
 * - Requesting hints from the worker
 * - Managing ghost nodes
 * - Converting accepted hints to real tactic nodes
 */
export function useHintSystem() {
  // Subscribe to goalHints for rendering ghost nodes
  const goalHints = useHintStore((s) => s.goalHints);

  // Store getState functions in refs (these never change)
  const getProofState = useRef(useProofStore.getState).current;
  const getHintState = useRef(useHintStore.getState).current;

  /**
   * Request a hint for a specific goal
   * Uses store.getState() to avoid dependency on changing state
   */
  const requestHint = useCallback(async (goalId: string) => {
    const proofStore = getProofState();
    const hintStore = getHintState();

    const sessionId = proofStore.sessionId;
    const nodes = proofStore.nodes;
    const apiKey = hintStore.apiKey;
    const generalLlmProxyUrl = hintStore.generalLlmProxyUrl;
    const loraServerUrl = hintStore.loraServerUrl;
    const loraApiKey = hintStore.loraApiKey;

    if (!sessionId) return;
    const isCurrentSession = () => getProofState().sessionId === sessionId;

    hintStore.requestHint(goalId);

    // Get existing hint state for this goal
    const existingState = hintStore.goalHints.get(goalId);
    const currentLevel: HintLevel = existingState?.currentLevel || 'category';
    const previousHint = existingState?.hints[existingState.hints.length - 1];

    try {
      const hint = await proofWorker.getHint({
        sessionId,
        goalId,
        currentLevel,
        previousHint,
        apiKey: apiKey || undefined,
        generalLlmProxyUrl: generalLlmProxyUrl || undefined,
        loraServerUrl: loraServerUrl || undefined,
        loraApiKey: loraApiKey || undefined,
      });
      // Goal IDs repeat across proofs, so a late answer would land on another proof's goal.
      if (!isCurrentSession()) return;

      // Update hint state
      hintStore.updateHint(goalId, hint);

      // Create ghost node for the hint
      const goalNode = nodes.find((n) => n.id === goalId);
      if (goalNode) {
        const ghostNode: GhostNode = {
          id: `ghost-${nanoid(8)}`,
          goalId,
          position: belowGoal(goalNode),
          hint,
          isLoading: false,
        };
        hintStore.setGhostNode(goalId, ghostNode);
      }
    } catch (error) {
      if (!isCurrentSession()) return;
      console.error('[useHintSystem] Error requesting hint:', error);
      hintStore.setError(goalId, String(error));
    }
  }, [getProofState, getHintState]);

  /**
   * Request more detail for an existing hint
   */
  const getMoreDetail = useCallback(async (goalId: string) => {
    const proofStore = getProofState();
    const hintStore = getHintState();

    const sessionId = proofStore.sessionId;
    const apiKey = hintStore.apiKey;
    const generalLlmProxyUrl = hintStore.generalLlmProxyUrl;
    const loraServerUrl = hintStore.loraServerUrl;
    const loraApiKey = hintStore.loraApiKey;

    if (!sessionId) return;
    const isCurrentSession = () => getProofState().sessionId === sessionId;

    const existingState = hintStore.goalHints.get(goalId);
    if (!existingState || existingState.currentLevel === 'full') return;

    // Advance to next level
    const nextLevel: HintLevel =
      existingState.currentLevel === 'category' ? 'tactic' : 'full';

    // Mark as loading
    hintStore.setLoading(goalId, true);

    try {
      const previousHint = existingState.hints[existingState.hints.length - 1];

      const hint = await proofWorker.getHint({
        sessionId,
        goalId,
        currentLevel: nextLevel,
        previousHint,
        apiKey: apiKey || undefined,
        generalLlmProxyUrl: generalLlmProxyUrl || undefined,
        loraServerUrl: loraServerUrl || undefined,
        loraApiKey: loraApiKey || undefined,
      });
      // Goal IDs repeat across proofs, so a late answer would land on another proof's goal.
      if (!isCurrentSession()) return;

      // Update hint state
      hintStore.updateHint(goalId, hint);

      // Update ghost node with new hint
      const currentGhost = useHintStore.getState().goalHints.get(goalId)?.ghostNode;
      if (currentGhost && currentGhost.id === existingState.ghostNode?.id) {
        hintStore.setGhostNode(goalId, {
          ...currentGhost,
          hint,
          isLoading: false,
        });
      }
    } catch (error) {
      if (!isCurrentSession()) return;
      console.error('[useHintSystem] Error getting more detail:', error);
      hintStore.setError(goalId, String(error));
    }
  }, [getProofState, getHintState]);

  /**
   * Accept a ghost node and convert it to a real tactic node
   */
  const acceptGhostNode = useCallback((goalId: string) => {
    const proofStore = getProofState();
    const hintStore = getHintState();

    const nodes = proofStore.nodes;
    const hintState = hintStore.goalHints.get(goalId);

    if (!hintState?.ghostNode?.hint.tacticType) {
      console.warn('[useHintSystem] Cannot accept hint without tactic type');
      return;
    }

    const { hint } = hintState.ghostNode;
    const goalNode = nodes.find((n) => n.id === goalId);

    if (!goalNode || goalNode.type !== 'goal') return;

    // Determine initial status based on whether we have all parameters (derived from protocol)
    const tacticType = hint.tacticType!;
    const reqs = TACTIC_REQUIREMENTS[tacticType as TacticType];
    const needsVariable = reqs?.variableName === true;
    const needsExpression = reqs?.expression === true;
    const isParameterless = !reqs?.variableName && !reqs?.expression;

    let initialStatus: 'incomplete' | 'ready' = 'incomplete';
    if (isParameterless) {
      initialStatus = 'ready';
    } else if (hint.parameters) {
      if (needsVariable && hint.parameters.variableName) {
        initialStatus = 'ready';
      } else if (needsExpression && hint.parameters.expression) {
        initialStatus = 'ready';
      } else if (tacticType === 'intro' && hint.parameters.variableName) {
        initialStatus = 'ready';
      }
    }

    // Create the real tactic node
    const tacticNodeId = proofStore.addTacticNode(
      {
        kind: 'tactic',
        tacticType: tacticType as TacticType,
        displayName: getTactic(tacticType as TacticType).displayName,
        parameters: hint.parameters || {},
        status: initialStatus,
        connectedGoalId: goalId,
      },
      belowGoal(goalNode),
    );

    // Use the same handles and edge kind as a manual goal-to-tactic connection.
    proofStore.connectNodes(goalId, tacticNodeId, { kind: 'goal-to-tactic' });

    // Consume the hint before scheduling application, so a second click cannot duplicate it.
    hintStore.dismissGhostNode(goalId);

    // Match manual connection: apply ready tactics, or wait for missing parameters.
    if (initialStatus === 'ready') {
      void triggerApplyTactic(goalId, tacticType as TacticType, hint.parameters || {}, tacticNodeId);
    }
  }, [getProofState, getHintState]);

  /**
   * Dismiss a ghost node
   */
  const dismissGhostNode = useCallback((goalId: string) => {
    const hintStore = getHintState();
    hintStore.dismissGhostNode(goalId);
  }, [getHintState]);

  return {
    requestHint,
    getMoreDetail,
    acceptGhostNode,
    dismissGhostNode,
    goalHints,
  };
}
