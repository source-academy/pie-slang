import { ConductorError } from "@sourceacademy/conductor/common";
import { BasicEvaluator } from "@sourceacademy/conductor/runner";
import { evaluatePie } from "./main";

// The returned text is the chunk's result; an error is sent on its own channel, because the runner
// does not report an exception that a chunk throws.
export class PieEvaluator extends BasicEvaluator {
  async evaluateChunk(chunk: string): Promise<string | undefined> {
    try {
      const result = evaluatePie(chunk);
      return result === "" ? undefined : result;
    } catch (error) {
      this.conductor.sendError(
        new ConductorError(error instanceof Error ? error.message : String(error)),
      );
      return undefined;
    }
  }
}
