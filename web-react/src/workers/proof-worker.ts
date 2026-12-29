import { loggedAiFetch } from "@pie/solver/ai-call-log";
import * as Comlink from "comlink";
import { nanoid } from "nanoid";
import {
  type TacticType,
  type TacticParams,
  type Goal,
  type GoalNode as ProtoGoalNode,
  type ProofTree,
  type ContextEntry,
  type GlobalEntry,
  type StartSessionResponse,
  type ApplyTacticResponse,
  type HintResponse,
  type HintRequest,
  type ScanFileResponse,
  type ErrorDetail,
  TACTIC_REQUIREMENTS,
} from "@pie/protocol";
import type { Context } from "@pie/utils/context";
import type { Perhaps } from "@pie/types/utils";
import { readableTacticError } from "./tactic-error";
import type {
  ProofTreeData as RawProofTree,
  SerializableGoalNode as RawGoalNode,
} from "@pie/tactics/proofstate";

// ============================================
// Session storage
// ============================================

interface ProofSession {
  id: string;
  proofManager: any; // ProofManager from @pie/tactics — dynamic import
  ctx: any;          // Context from @pie/utils — dynamic import
  claimName: string;
  claimType: string;
  /** Global definitions available before the proof started (for LoRA context) */
  globalDefinitions: GlobalEntry[];
  /** Global theorems available before the proof started (for LoRA context) */
  globalTheorems: GlobalEntry[];
  /** Validated LoRA predictions for this proof, keyed by goal ID. Goal IDs repeat across proofs, so the cache lives with the session. */
  loraPredictions: Map<string, LoraPrediction>;
}

const sessions = new Map<string, ProofSession>();

// ============================================
// LoRA prediction cache
// ============================================

interface LoraPrediction {
  tactic: string;
  tacticHead: string;
  category: string;
  validated: boolean;
}

/**
 * How long to wait for /predict before falling back. The public build sends
 * /predict to the proxy Worker, which waits for a cold Runpod endpoint to load
 * the model, so the cap matches the one for polling Runpod directly.
 */
const LORA_REQUEST_TIMEOUT_MS = 180_000;


// ============================================
// Shared helpers
// ============================================

/**
 * Transform raw proof tree data from ProofManager into protocol-conformant GoalNode.
 * Single implementation — used by both startSession and getProofTree.
 */
function transformGoalNode(node: RawGoalNode): ProtoGoalNode {
  const goal: Goal = {
    id: node.goal.id,
    type: node.goal.type,
    expandedType: node.goal.expandedType,
    context: node.goal.contextEntries.map((e): ContextEntry => ({
      name: e.name,
      type: e.type,
      introducedBy: e.introducedBy || undefined,
    })),
    isComplete: node.goal.isComplete,
    isCurrent: node.goal.isCurrent,
  };

  // Children first, so each node reads its children's result instead of
  // walking its whole subtree again (linear in the size of the tree).
  const children = node.children.map(transformGoalNode);
  const isComplete = node.goal.isComplete || !!node.completedBy;

  return {
    goal,
    children,
    appliedTactic: node.appliedTactic,
    completedBy: node.completedBy,
    isSubtreeComplete:
      isComplete && children.every((child: ProtoGoalNode) => child.isSubtreeComplete),
  };
}

/** Build a ProofTree from raw ProofManager data. */
function buildProofTree(rawData: RawProofTree): ProofTree {
  return {
    root: transformGoalNode(rawData.root),
    isComplete: rawData.isComplete,
    currentGoalId: rawData.currentGoalId,
  };
}

/** Names in a proof script of the tactics that applyTactic builds through the script parser. */
const SCRIPT_TACTIC_NAMES: Partial<Record<TacticType, string>> = {
  symm: "symm",
  apply: "apply",
  trans: "trans",
  cong: "cong",
  rewrite: "rewrite",
  elimEqual: "elim-Equal",
  elimVec: "elim-Vec",
};

function errorText(error: unknown): string {
  return error instanceof Error ? error.message : String(error);
}

type SugarModule = typeof import("@pie/unparser/sugar");

/**
 * The type of a name in the context, as the source writes types: the hint
 * models are trained on that form.
 */
function typeOf(ctx: Context, name: string, { sugarType }: SugarModule): string {
  const binding = ctx.get(name);
  return binding ? sugarType(binding.type.readBackType(ctx), ctx) : "unknown";
}

/** Create an empty proof tree for error responses. */
function emptyProofTree(): ProofTree {
  return {
    root: {
      goal: { id: "", type: "", context: [], isComplete: false, isCurrent: false },
      children: [],
    },
    isComplete: false,
    currentGoalId: null,
  };
}

// ============================================
// Worker API
// ============================================

export interface ProofWorkerAPI {
  startSession: (
    sourceCode: string,
    claimName: string,
  ) => Promise<StartSessionResponse>;
  applyTactic: (
    sessionId: string,
    goalId: string,
    tacticType: string,
    params?: TacticParams,
  ) => Promise<ApplyTacticResponse>;
  closeSession: (sessionId: string) => void;
  getProofTree: (sessionId: string) => ProofTree | null;
  getHint: (request: HintRequest) => Promise<HintResponse>;
  /** Lists what the source declares. Rejects if the source cannot be parsed. */
  scanFile: (sourceCode: string) => Promise<ScanFileResponse>;
}

export const proofWorkerAPI: ProofWorkerAPI = {
  async scanFile(sourceCode: string) {
    // Dynamically import Pie modules
    const {
      schemeParse,
      pieDeclarationParser,
      Claim,
      Definition,
      DefineTactically,
    } = await import("@pie/parser/parser");
    const {
      initCtx,
      addClaimToContext,
      addDefineToContext,
      addDefineTacticallyToContext,
    } = await import("@pie/utils/context");
    const { go } = await import("@pie/types/utils");
    const sugar = await import("@pie/unparser/sugar");
    const { clearQueue, todoQueue } = await import("@pie/solver/todo-solver");

    // Parse source code
    const astList = schemeParse(sourceCode);
    if (!astList || !Array.isArray(astList)) {
      throw new Error("Failed to parse source code");
    }

    clearQueue();
    let ctx = initCtx;
    const definitions: GlobalEntry[] = [];
    const theorems: GlobalEntry[] = [];
    /** Type of each claim not proved yet. */
    const openClaims = new Map<string, string>();
    const claimsWithTodo = new Set<string>();

    // A declaration that does not check is skipped, and the rest are still
    // listed; the editor reports why. The checker throws some of its errors.
    const check = <T>(declare: () => Perhaps<T>): T | undefined => {
      try {
        const result = declare();
        return result instanceof go ? result.result : undefined;
      } catch {
        return undefined;
      }
    };

    for (const ast of astList) {
      const src = pieDeclarationParser.parseDeclaration(ast);
      if (src instanceof Claim) {
        if (ctx.has(src.name)) continue;
        ctx = check(() => addClaimToContext(ctx, src.name, src.location, src.type)) ?? ctx;
        // Listed even if its type does not check: its proof must not be dropped
        // while the user is editing that type.
        openClaims.set(src.name, typeOf(ctx, src.name, sugar));
      } else if (src instanceof Definition) {
        const next = check(() => addDefineToContext(ctx, src.name, src.location, src.expr));
        if (!next) continue;
        ctx = next;
        definitions.push({ name: src.name, type: typeOf(ctx, src.name, sugar), kind: "definition" });
        openClaims.delete(src.name);
      } else if (src instanceof DefineTactically) {
        const todosBefore = todoQueue.length;
        const next = check(() => addDefineTacticallyToContext(ctx, src.name, src.location, src.tactics));
        if (!next) continue;
        ctx = next.context;
        // The checker accepts TODO in a script, but a proof with a hole is not a proof yet.
        if (todoQueue.length > todosBefore) {
          claimsWithTodo.add(src.name);
          continue;
        }
        theorems.push({ name: src.name, type: typeOf(ctx, src.name, sugar), kind: "theorem" });
        openClaims.delete(src.name);
      }
    }

    const claims = [...openClaims].map(([name, type]): GlobalEntry => ({
      name, type, kind: "claim", ...(claimsWithTodo.has(name) && { hasTodo: true }),
    }));
    return { definitions, theorems, claims };
  },

  async startSession(
    sourceCode: string,
    claimName: string,
  ): Promise<StartSessionResponse> {
    try {
      // Dynamically import Pie modules
      const {
        schemeParse,
        pieDeclarationParser,
        Claim,
        Definition,
        DefineTactically,
      } = await import("@pie/parser/parser");
      const {
        initCtx,
        addClaimToContext,
        addDefineToContext,
        addDefineTacticallyToContext,
      } = await import("@pie/utils/context");
      const { go, stop } = await import("@pie/types/utils");
      const { ProofManager } = await import("@pie/tactics/proof-manager");
      const { Location, Syntax } = await import("@pie/utils/locations");
      const { Position } = await import("@scheme/transpiler/types/location");
      const sugar = await import("@pie/unparser/sugar");
      const { clearQueue } = await import("@pie/solver/todo-solver");

      // Create a dummy location
      const pos = new Position(1, 0);
      const syntax = new Syntax(pos, pos, "");
      const dummyLoc = new Location(syntax, false);

      // Parse source code
      const astList = schemeParse(sourceCode);
      if (!astList || !Array.isArray(astList)) {
        throw new Error("Failed to parse source code");
      }

      // An open claim is not a fact yet, so a proof may use only what the source
      // defines or proves. The claim under proof is the one exception.
      const usableNames = new Set<string>([claimName]);
      for (const node of astList) {
        const src = pieDeclarationParser.parseDeclaration(node);
        if (src instanceof Definition || src instanceof DefineTactically) {
          usableNames.add(src.name);
        }
      }

      clearQueue();
      let ctx = initCtx;
      const globalDefinitions: GlobalEntry[] = [];
      const globalTheorems: GlobalEntry[] = [];

      for (const node of astList) {
        const src = pieDeclarationParser.parseDeclaration(node);

        if (src instanceof Claim) {
          if (!usableNames.has(src.name)) continue;

          const result = addClaimToContext(ctx, src.name, src.location, src.type);
          if (result instanceof stop) {
            throw new Error(`Claim error: ${result.message}`);
          }
          if (result instanceof go) ctx = result.result;

          // Nothing declared after the claim is available to its proof. This also
          // skips a proof it already has, so it can be proved again.
          if (src.name === claimName) break;
        } else if (src instanceof Definition) {
          const result = addDefineToContext(ctx, src.name, src.location, src.expr);
          if (result instanceof stop) {
            throw new Error(`Definition error: ${result.message}`);
          }
          if (result instanceof go) ctx = result.result;
          globalDefinitions.push({
            name: src.name,
            type: typeOf(ctx, src.name, sugar),
            kind: "definition",
          });
        } else if (src instanceof DefineTactically) {
          try {
            const result = addDefineTacticallyToContext(ctx, src.name, src.location, src.tactics);
            if (result instanceof go) {
              ctx = result.result.context;
              globalTheorems.push({
                name: src.name,
                type: typeOf(ctx, src.name, sugar),
                kind: "theorem",
              });
            }
          } catch {
            // A theorem whose proof does not check is left out; the editor reports why.
          }
        }
      }

      const pm = new ProofManager();
      const startResult = pm.startProof(claimName, ctx, dummyLoc);

      if (startResult instanceof stop) {
        throw new Error(`Failed to start proof: ${startResult.message}`);
      }

      // Get proof tree data from the ProofManager
      const rawProofTreeData = pm.getProofTreeData();
      if (!rawProofTreeData) {
        throw new Error("ProofManager returned null proof tree data");
      }
      const proofTree = buildProofTree(rawProofTreeData);

      const claimType = typeOf(ctx, claimName, sugar);

      // Save session
      const sessionId = nanoid();
      sessions.set(sessionId, {
        id: sessionId,
        proofManager: pm,
        ctx,
        claimName,
        claimType,
        globalDefinitions,
        globalTheorems,
        loraPredictions: new Map(),
      });

      return {
        sessionId,
        proofTree,
        globalContext: {
          definitions: globalDefinitions,
          theorems: globalTheorems,
        },
        claimType,
      } satisfies StartSessionResponse;
    } catch (error) {
      console.error("[ProofWorker] Error:", error);
      throw error;
    }
  },

  async applyTactic(
    sessionId: string,
    goalId: string,
    tacticType: string,
    params: TacticParams = {},
  ): Promise<ApplyTacticResponse> {
    const fail = (error: string, errorDetail?: ErrorDetail): ApplyTacticResponse => ({
      success: false,
      proofTree: this.getProofTree(sessionId) ?? emptyProofTree(),
      error,
      errorDetail,
    });

    const session = sessions.get(sessionId);
    if (!session) {
      return fail(`Session not found: ${sessionId}`);
    }

    try {
      // Import tactic classes
      const tactics = await import("@pie/tactics/tactics");
      const { Location, Syntax } = await import("@pie/utils/locations");
      const { Position } = await import("@scheme/transpiler/types/location");
      const { Parser } = await import("@pie/parser/parser");
      const { stop } = await import("@pie/types/utils");

      // Set the current goal to the one the user dropped onto
      const pm = session.proofManager;
      if (pm.currentState) {
        const goalSet = pm.currentState.setCurrentGoalById(goalId);
        if (!goalSet) {
          return fail(`Goal not found: ${goalId}`);
        }
        // Check if goal is already complete
        if (pm.currentState.currentGoal.isComplete) {
          return fail("Cannot apply tactic to a completed goal");
        }
        // In the visual editor, users explicitly select which goal to work on,
        // so we reset pendingBranches. The "then block" requirement is for
        // the textual DSL where tactics are applied in sequence.
        pm.currentState.pendingBranches = 0;
      }

      // Create dummy location
      const pos = new Position(1, 0);
      const syntax = new Syntax(pos, pos, "");
      const loc = new Location(syntax, false);

      // Create tactic based on type
      let tactic: InstanceType<typeof tactics.Tactic>;

      switch (tacticType) {
        case "intro":
          tactic = new tactics.IntroTactic(loc, params.variableName);
          break;

        case "exact":
          if (!params.expression) {
            return fail("exact tactic requires an expression parameter");
          }
          tactic = new tactics.ExactTactic(loc, Parser.parsePie(params.expression));
          break;

        case "exists":
          if (!params.expression) {
            return fail("exists tactic requires an expression parameter");
          }
          tactic = new tactics.ExistsTactic(
            loc,
            Parser.parsePie(params.expression),
            params.variableName,
          );
          break;

        case "todo":
          // The hole of the language, so an unfinished proof can still be written to the source.
          tactic = new tactics.ExactTactic(loc, Parser.parsePie("TODO"));
          break;

        case "split":
          tactic = new tactics.SpiltTactic(loc); // Note: typo in original code
          break;

        case "left":
          tactic = new tactics.LeftTactic(loc);
          break;

        case "right":
          tactic = new tactics.RightTactic(loc);
          break;

        case "elimNat":
        case "induction":
          if (!params.variableName) {
            return fail("elimNat tactic requires a target variable name");
          }
          tactic = new tactics.EliminateNatTactic(loc, params.variableName);
          break;

        case "elimList":
          if (!params.variableName) {
            return fail("elimList tactic requires a target variable name");
          }
          tactic = new tactics.EliminateListTactic(loc, params.variableName);
          break;

        case "elimEither":
          if (!params.variableName) {
            return fail("elimEither tactic requires a target variable name");
          }
          tactic = new tactics.EliminateEitherTactic(loc, params.variableName);
          break;

        case "elimAbsurd":
          if (!params.variableName) {
            return fail("elimAbsurd tactic requires a target variable name");
          }
          tactic = new tactics.EliminateAbsurdTactic(loc, params.variableName);
          break;

        case "symm":
        case "apply":
        case "trans":
        case "cong":
        case "rewrite":
        case "elimEqual":
        case "elimVec": {
          // These take the same arguments as in a proof script, so the script parser builds them.
          const scriptName = SCRIPT_TACTIC_NAMES[tacticType];
          const args = [params.variableName, params.expression]
            .filter((arg): arg is string => !!arg && arg.trim() !== "")
            .join(" ");
          const requirement = TACTIC_REQUIREMENTS[tacticType];
          if ((requirement.variableName && !params.variableName) || (requirement.expression && !params.expression)) {
            return fail(`${scriptName} tactic requires ${requirement.expression ? "an expression" : "a target variable name"}`);
          }
          try {
            const { schemeParse } = await import("@pie/parser/parser");
            tactic = Parser.parseToTactics(schemeParse(`(${scriptName} ${args})`)[0]);
          } catch (e) {
            return fail(`Could not read the arguments of ${scriptName}: ${readableTacticError(errorText(e))}`);
          }
          break;
        }

        default:
          return fail(`Unknown tactic type: ${tacticType}`);
      }

      // Apply the tactic
      const result = session.proofManager.applyTactic(tactic);

      if (result instanceof stop) {
        const errorMsg = readableTacticError(result.message.toString());
        let errorDetail: ErrorDetail | undefined;

        // Parse structured error info from the error message
        if (tacticType === "exact" && params.expression) {
          // Check if the lemma/expression has a Pi type (needs parameters)
          const exprName = params.expression.trim();
          // Look up expression in the current goal's context
          const currentGoal = session.proofManager?.currentState?.getCurrentGoal?.();
          if (currentGoal?.result?.context) {
            const ctx = currentGoal.result.context;
            const binding = ctx.get(exprName);
            if (binding && binding.type) {
              try {
                const typeStr = binding.type.readBackType(ctx).prettyPrint();
                if (typeStr.startsWith("(Π") || typeStr.startsWith("(Pi")) {
                  // Count Pi-type parameters
                  const paramCount = typeStr.match(/\((?:Π|Pi)(?=\s)/g)?.length ?? 0;
                  errorDetail = {
                    kind: "pi-type-hint",
                    lemmaName: exprName,
                    paramCount,
                    message: errorMsg,
                  };
                }
              } catch { /* ignore readBack errors */ }
            }
          }

          // Detect type mismatch from error message patterns
          if (!errorDetail) {
            const expectedMatch = errorMsg.match(/Expected\s+(.*?)(?:\s+but|\s*,)/i);
            const gotMatch = errorMsg.match(/(?:but\s+got|got)\s+(.*)/i);
            if (expectedMatch && gotMatch) {
              errorDetail = {
                kind: "type-mismatch",
                expected: expectedMatch[1].trim(),
                got: gotMatch[1].trim(),
                message: errorMsg,
              };
            }
          }
        }

        if (!errorDetail) {
          errorDetail = { kind: "generic", message: errorMsg };
        }

        return fail(errorMsg, errorDetail);
      }

      // Get updated proof tree
      const proofTree = this.getProofTree(sessionId);
      if (!proofTree) {
        return fail("Failed to get proof tree after applying tactic");
      }

      return {
        success: true,
        proofTree,
      };
    } catch (error) {
      console.error("[ProofWorker] Error applying tactic:", error);
      return fail(readableTacticError(errorText(error)));
    }
  },

  closeSession(sessionId: string): void {
    sessions.delete(sessionId);
  },

  getProofTree(sessionId: string): ProofTree | null {
    const session = sessions.get(sessionId);
    if (!session) return null;

    const rawData = session.proofManager.getProofTreeData();
    if (!rawData) return null;

    return buildProofTree(rawData);
  },

  async getHint(request: HintRequest): Promise<HintResponse> {

    const session = sessions.get(request.sessionId);
    if (!session) {
      return {
        level: request.currentLevel,
        explanation: "Session not found. Please start a new proof.",
        confidence: 0,
      };
    }

    try {
      // Find the goal in the proof tree
      const proofTree = this.getProofTree(request.sessionId);
      if (!proofTree) {
        return {
          level: request.currentLevel,
          explanation: "Could not get proof tree.",
          confidence: 0,
        };
      }

      // Find the specific goal
      const goal = findGoalById(proofTree.root, request.goalId);
      if (!goal) {
        return {
          level: request.currentLevel,
          explanation: "Goal not found.",
          confidence: 0,
        };
      }

      const context = goal.goal.context.map((c) => ({
        name: c.name,
        type: c.type,
      }));

      // Build proof state text matching LoRA training format for DeepSeek context
      const globalNames = new Set<string>();
      const defLines: string[] = [];
      for (const entry of [
        ...session.globalDefinitions,
        ...session.globalTheorems,
      ]) {
        if (!globalNames.has(entry.name)) {
          globalNames.add(entry.name);
          defLines.push(`  ${entry.name} : ${entry.type}`);
        }
      }
      const localLines = context
        .filter(
          (c) => !globalNames.has(c.name) && c.name !== session.claimName,
        )
        .map((c) => `  ${c.name} : ${c.type}`);
      const proofStateParts: string[] = [];
      if (defLines.length > 0)
        proofStateParts.push("Definitions:\n" + defLines.join("\n"));
      if (localLines.length > 0)
        proofStateParts.push("Local variables:\n" + localLines.join("\n"));
      proofStateParts.push(`Goal: ${goal.goal.type}`);
      const proofStateText = proofStateParts.join("\n");

      // ── LoRA path: predict → validate → cache → DeepSeek explain ──

      // Try to get LoRA prediction (only on first hint request for this goal)
      let loraPrediction: LoraPrediction | undefined =
        session.loraPredictions.get(request.goalId);

      if (!loraPrediction && request.loraServerUrl) {
        loraPrediction = (await fetchAndValidateLoraPrediction(
          request.loraServerUrl,
          request.sessionId,
          request.goalId,
          goal.goal.type,
          goal.goal.context,
          session,
          request.loraApiKey,
        )) ?? undefined;
        if (loraPrediction) {
          session.loraPredictions.set(request.goalId, loraPrediction);
        }
      }

      const generalLlm = { apiKey: request.apiKey, proxyUrl: request.generalLlmProxyUrl };
      const { hasGeneralLlm } = await import("@pie/solver/deepseek-client");

      // If we have a validated LoRA prediction, use DeepSeek to explain it
      if (loraPrediction?.validated && hasGeneralLlm(generalLlm)) {
        try {
          const { explainTactic } = await import(
            "@pie/solver/hint-generator"
          );
          const explainRequest = {
            predictedTactic: loraPrediction.tactic,
            tacticCategory: loraPrediction.category,
            goalType: goal.goal.type,
            context,
            level: request.currentLevel,
            proofStateText,
          };
          const hint = await explainTactic(generalLlm, explainRequest);
          const finalHint = { ...hint, source: "lora" as const };
          return finalHint;
        } catch {
          // Fall through to LoRA-without-DeepSeek path
        }
      }

      // If we have a validated LoRA prediction but no DeepSeek API key (or DeepSeek failed),
      // provide a simple structured hint from the prediction using the built-in fallback
      if (loraPrediction?.validated) {
        const { explainTactic } = await import("@pie/solver/hint-generator");
        const explainRequest = {
          predictedTactic: loraPrediction.tactic,
          tacticCategory: loraPrediction.category,
          goalType: goal.goal.type,
          context,
          level: request.currentLevel,
          proofStateText,
        };
        const hint = await explainTactic("", explainRequest);
        return { ...hint, source: "lora" };
      }

      // ── Legacy path: DeepSeek-only or rule-based ──

      const hintRequest = {
        goalType: goal.goal.type,
        context,
        availableTactics: (
          Object.keys(TACTIC_REQUIREMENTS) as TacticType[]
        ).filter((t) => t !== "todo"),
        currentLevel: request.currentLevel,
        previousHint: request.previousHint,
      };

      const { generateProgressiveHint, generateRuleBasedHint } =
        await import("@pie/solver/hint-generator");

      // Try AI-powered hint if API key is provided
      if (hasGeneralLlm(generalLlm)) {
        try {
          const hint = await generateProgressiveHint(
            generalLlm,
            hintRequest,
          );
          return { ...hint, source: "deepseek" };
        } catch {
          // Preserve the rule fallback without logging provider error contents.
        }
      }

      // Fallback to rule-based hints
      const hint = generateRuleBasedHint(hintRequest);
      return { ...hint, source: "rule-based" };
    } catch (error) {
      return {
        level: request.currentLevel,
        explanation: `Error generating hint: ${String(error)}`,
        confidence: 0,
      };
    }
  },
};

/**
 * Call a Runpod serverless endpoint and return the handler's `output` object
 * (which follows the same shape as the local /predict response), or null.
 *
 * Runpod protocol: POST {base}/runsync with `Authorization: Bearer <key>` and a
 * body of `{ input: <requestBody> }`. When a worker is warm this returns
 * `{ status: "COMPLETED", output: {...} }` in ~1-2s. On a cold start the 7B
 * model reload can exceed runsync's ~60s ceiling, in which case the response is
 * `{ id, status: "IN_PROGRESS" }` and we poll {base}/status/{id} until done.
 *
 * `url` may be given as the endpoint base (…/v2/<id>) or with a trailing
 * /runsync or /run — both are normalized here.
 */
async function fetchRunpodPrediction(
  url: string,
  input: unknown,
  apiKey: string | undefined,
): Promise<{ tactic?: string; tactic_head?: string; category?: string } | null> {
  const base = url.replace(/\/(runsync|run|status)$/, "");
  const headers: Record<string, string> = { "Content-Type": "application/json" };
  if (apiKey) headers["Authorization"] = `Bearer ${apiKey}`;

  const syncResp = await loggedAiFetch({ provider: 'runpod', operation: 'prediction' }, `${base}/runsync`, {
    method: "POST",
    headers,
    body: JSON.stringify({ input }),
  });
  if (!syncResp.ok) {
    return null;
  }

  let job: { id?: string; status?: string; output?: { tactic?: string; tactic_head?: string; category?: string } } =
    await syncResp.json();

  // Poll for completion if the job did not finish within runsync's window.
  const deadlineMs = Date.now() + LORA_REQUEST_TIMEOUT_MS; // covers a cold 7B reload
  while (job.status !== "COMPLETED") {
    if (job.status === "FAILED" || job.status === "CANCELLED" || job.status === "TIMED_OUT") {
      return null;
    }
    if (!job.id) {
      return null;
    }
    if (Date.now() > deadlineMs) {
      return null;
    }
    await new Promise((r) => setTimeout(r, 2000));
    const st = await loggedAiFetch({ provider: 'runpod', operation: 'poll' }, `${base}/status/${job.id}`, { headers });
    if (!st.ok) {
      return null;
    }
    job = await st.json();
  }
  return job.output ?? null;
}

/**
 * Fetch a tactic prediction from the LoRA server (local serve.py or Runpod
 * serverless) and validate it by parsing the tactic against the proof state.
 *
 * Returns null if the server is unreachable or the prediction is invalid.
 */
async function fetchAndValidateLoraPrediction(
  loraServerUrl: string,
  _sessionId: string,
  _goalId: string,
  goalType: string,
  goalContext: ContextEntry[],
  session: ProofSession,
  loraApiKey?: string,
): Promise<LoraPrediction | null> {
  // 1. Fetch prediction from LoRA server
  let tactic: string;
  let tacticHead: string;
  let category: string;

  try {
    const url = loraServerUrl.replace(/\/+$/, "");

    // Global context: definitions + theorems from session (deduplicated).
    // Types are already sugared via sugarType in startSession.
    const globalNames = new Set<string>();
    const globalCtx: Array<{ name: string; type: string }> = [];
    for (const entry of [
      ...session.globalDefinitions,
      ...session.globalTheorems,
    ]) {
      if (!globalNames.has(entry.name)) {
        globalNames.add(entry.name);
        globalCtx.push({ name: entry.name, type: entry.type });
      }
    }

    // Local context: only entries NOT in global context and NOT the claim being proved.
    // Types are now sugared at the source (proofstate.ts uses sugarType).
    const localCtx = goalContext
      .filter(
        (c) => !globalNames.has(c.name) && c.name !== session.claimName,
      )
      .map((c) => ({ name: c.name, type: c.type }));

    const requestBody = {
      goal: goalType,
      globalContext: globalCtx,
      localContext: localCtx,
    };

    // Runpod serverless (api.runpod.ai) speaks a different protocol than the
    // local serve.py: POST .../runsync with a Bearer token, the body wrapped in
    // { input }, and the tactic returned under `output`. A local server exposes
    // POST /predict directly. Detect by host.
    let data: {
      tactic?: string;
      tactic_head?: string;
      category?: string;
    } | null;

    if (url.includes("runpod.ai")) {
      data = await fetchRunpodPrediction(url, requestBody, loraApiKey);
      if (!data) return null;
    } else {
      const resp = await loggedAiFetch({ provider: 'lora', operation: 'prediction' }, `${url}/predict`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(requestBody),
        // A server that hangs must not block the fallback to the general LLM or rules.
        signal: AbortSignal.timeout(LORA_REQUEST_TIMEOUT_MS),
      });

      if (!resp.ok) {
        return null;
      }

      data = await resp.json();
    }
    if (!data || typeof data.tactic !== "string") {
      return null;
    }
    tactic = data.tactic.trim();
    tacticHead = data.tactic_head ?? "";
    category = data.category ?? "unknown";

    // Sanitize: if the model produced multi-line output or a very long
    // "exact" expression (full proof term), it's not a useful single-step
    // tactic hint. Reject it so we fall back to DeepSeek.
    if (tactic.includes("\n") || tactic.length > 100) {
      return null;
    }
  } catch {
    return null;
  }

  // 2. Validate by parsing the tactic string.
  //    We verify the tactic parses correctly and has a recognized type.
  //    Full type-checking (dry-run) would require cloning the proof state,
  //    which ProofManager doesn't support. Parse validation catches most
  //    LoRA errors (malformed output, unknown tactic names).
  let validated: boolean;
  try {
    const { schemeParse, Parser } = await import("@pie/parser/parser");

    // Parse the tactic string
    const wrapped = tactic.trim().startsWith("(") ? tactic : `(${tactic})`;
    const parsed = schemeParse(wrapped);
    Parser.parseToTactics(parsed[0]);

    // If parsing succeeded, the tactic is structurally valid
    validated = true;
  } catch {
    validated = false;
  }

  return { tactic, tacticHead, category, validated };
}

/**
 * Helper to find a goal by ID in the proof tree
 */
function findGoalById(
  node: ProtoGoalNode,
  goalId: string,
): ProtoGoalNode | null {
  if (node.goal.id === goalId) {
    return node;
  }
  for (const child of node.children) {
    const found = findGoalById(child, goalId);
    if (found) return found;
  }
  return null;
}

Comlink.expose(proofWorkerAPI);
