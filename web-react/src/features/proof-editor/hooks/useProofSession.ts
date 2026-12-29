import { useState, useCallback } from "react";
import { proofWorker } from "@/shared/lib/worker-client";
import {
  useExampleStore,
  useGoalDescriptionStore,
  useHintStore,
  useMetadataStore,
  useProofStore,
  useUIStore,
} from "../store";
import { generateProofScript } from "../utils/generate-proof-script";
import { insertProofScript } from "../utils/insert-proof-script";
import type {
  TacticParams,
  ApplyTacticResponse,
  ScanFileResponse,
} from "@pie/protocol";

/**
 * Talks to the proof worker and keeps the stores in step with its answers.
 *
 * `isLoading` and `error` are about starting a proof and belong to the calling
 * component: a rejected tactic shows on its goal, a broken source in the editor.
 */
export function useProofSession() {
  const [isLoading, setIsLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const setGlobalContext = useMetadataStore((s) => s.setGlobalContext);
  const syncFromWorker = useProofStore((s) => s.syncFromWorker);
  const sessionId = useProofStore((s) => s.sessionId);

  /** Starts a proof of the claim, replacing the session in progress. A failure is left in `error`. */
  const startSession = useCallback(
    async (sourceCode: string, claimName: string): Promise<void> => {
      setIsLoading(true);
      setError(null);

      try {
        const result = await proofWorker.startSession(sourceCode, claimName);
        const previousId = useProofStore.getState().sessionId;

        // These are keyed by goal ID, and goal IDs repeat across proofs.
        useHintStore.getState().clearAllHints();
        useGoalDescriptionStore.getState().clearAll();
        useUIStore.getState().selectNode(null);
        useUIStore.getState().setPendingTactic(null);

        syncFromWorker(result.proofTree, result.sessionId, claimName, result.globalContext.theorems);
        if (previousId) void proofWorker.closeSession(previousId);
      } catch (e) {
        setError(e instanceof Error ? e.message : String(e));
      } finally {
        setIsLoading(false);
      }
    },
    [syncFromWorker],
  );

  /** Applies a tactic to a goal. Returns null if another proof replaced the session meanwhile. */
  const applyTactic = useCallback(
    async (
      goalId: string,
      tacticType: string,
      params: TacticParams,
    ): Promise<ApplyTacticResponse | null> => {
      if (!sessionId) throw new Error("Start a proof first.");

      const result = await proofWorker.applyTactic(sessionId, goalId, tacticType, params);
      if (useProofStore.getState().sessionId !== sessionId) return null;

      if (result.success) {
        const { claimName } = useProofStore.getState();
        if (result.proofTree.isComplete && claimName) {
          const { exampleSource = "", setExampleSource } = useExampleStore.getState();
          const script = generateProofScript(result.proofTree, claimName);
          setExampleSource(insertProofScript(exampleSource, claimName, script));
        }
        syncFromWorker(result.proofTree, sessionId);
      }
      return result;
    },
    [sessionId, syncFromWorker],
  );

  const clearError = useCallback(() => setError(null), []);

  /** Lists what the source declares, and updates the Library with it. Rejects, changing nothing, if the source does not parse. */
  const scan = useCallback(
    async (sourceCode: string): Promise<ScanFileResponse> => {
      const result = await proofWorker.scanFile(sourceCode);
      setGlobalContext({ definitions: result.definitions, theorems: result.theorems });
      return result;
    },
    [setGlobalContext],
  );

  return { isLoading, error, clearError, sessionId, startSession, applyTactic, scan };
}
