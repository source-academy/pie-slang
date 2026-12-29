import * as Comlink from "comlink";
import type { Remote } from "comlink";
import type { ProofWorkerAPI } from "@/workers/proof-worker";
import type { DiagnosticsWorkerAPI } from "@/workers/diagnostics";
import ProofWorkerConstructor from "@/workers/proof-worker.ts?worker";
import DiagnosticsWorkerConstructor from "@/workers/diagnostics-worker.ts?worker";

function wrapWorker<T>(worker: Worker): Remote<T> {
  worker.onerror = (e) => {
    console.error("[Main] Worker error:", e.message, e.filename, e.lineno);
  };
  worker.onmessageerror = (e) => {
    console.error("[Main] Worker message error:", e);
  };
  return Comlink.wrap<T>(worker);
}

/**
 * Proof worker instance
 * Handles proof sessions and tactic applications
 */
export const proofWorker = wrapWorker<ProofWorkerAPI>(
  new ProofWorkerConstructor(),
);

/**
 * Diagnostics worker instance
 * Handles code analysis and editor diagnostics
 */
export const diagnosticsWorker = wrapWorker<DiagnosticsWorkerAPI>(
  new DiagnosticsWorkerConstructor(),
);
