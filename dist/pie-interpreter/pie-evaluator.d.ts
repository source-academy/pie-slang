import { BasicEvaluator, type IRunnerPlugin } from "@sourceacademy/conductor/runner";
export declare class PieEvaluator extends BasicEvaluator {
    private executionCount;
    constructor(conductor: IRunnerPlugin);
    evaluateChunk(chunk: string): Promise<void>;
}
//# sourceMappingURL=pie-evaluator.d.ts.map