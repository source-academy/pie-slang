// Educational hint generator - refactored from todo-solver.ts
// Provides educational hints instead of direct solutions
// Supports progressive hint levels: category → tactic → full

import { callDeepSeek, hasGeneralLlm, type GeneralLlmAccess } from "./deepseek-client";
import { SerializableContext } from "../utils/context";
import type { TacticCategory } from "./hint-types";
import { Parser } from "../parser/parser";
import { Pi } from "../types/source";
import { TACTIC_REQUIREMENTS } from "../protocol";

const MISSING_API_KEY_ERROR = new Error(
  "DEEPSEEK_API_KEY is not set. " +
    "Please provide an API key to use the hint system.",
);

/**
 * Progressive hint levels for educational scaffolding
 */
export type HintLevel = "category" | "tactic" | "full";

/**
 * Structured hint response for progressive hints
 */
export interface ProgressiveHint {
  level: HintLevel;
  category?: TacticCategory;
  tacticType?: string;
  parameters?: Record<string, string>;
  explanation: string;
  confidence: number; // 0-1, how confident the hint generator is
  /** Present for LoRA explanations, including fallback templates. */
  explanationSource?: "deepseek" | "template";
}

/**
 * Request for generating a hint
 */
export interface HintRequest {
  type: "todo" | "tactic";
  expectedType?: string;
  goalInfo?: string;
  context: SerializableContext | string[];
  availableDefinitions: string[];
  hypotheses?: string[];
}

/**
 * Request for progressive hints (used by the visual prover)
 */
export interface ProgressiveHintRequest {
  goalType: string;
  context: Array<{ name: string; type: string }>;
  availableTactics: string[];
  currentLevel: HintLevel;
  previousHint?: ProgressiveHint;
}

/**
 * Generate an educational hint for a TODO expression
 */
export async function generateTodoHint(
  apiKey: GeneralLlmAccess,
  expectedType: string,
  context: string[],
  availableDefinitions: string[],
): Promise<string> {
  if (!hasGeneralLlm(apiKey)) {
    throw MISSING_API_KEY_ERROR;
  }

  const contextSummary =
    context.length > 0 ? context.join("\n") : "No context available";

  const definitionsList =
    availableDefinitions.length > 0
      ? availableDefinitions.join("\n")
      : "No definitions available yet";

  const prompt = `You are a Socratic tutor for Pie, a dependently-typed programming language from "The Little Typer" book.

A student has a TODO expression that needs to have type: ${expectedType}

Available definitions in scope:
${definitionsList}

Context (hypotheses):
${contextSummary}

Provide a HINT (not a solution) to help the student think about what to use.

Guidelines:
- Do NOT write the solution directly
- Suggest what KIND of value they need (constructor, function application, eliminator, etc.)
- Mention relevant definitions they could use, but don't say exactly how
- Ask guiding questions when appropriate
- Keep it to 1-2 sentences

Example hints:
- "Think about what constructor makes a value of type Nat. What are the two constructors?"
- "You have a function 'double' in scope that might be relevant here. How could it help?"
- "Consider what eliminator you could use for a List to build this value."
- "Since this is a Pi type, you'll need a lambda. What should the body be?"

Your hint (1-2 sentences):`;

  try {
    return await callDeepSeek(apiKey, prompt);
  } catch (error: unknown) {
    const message = error instanceof Error ? error.message : String(error);
    throw new Error(`Failed to generate hint: ${message}`, { cause: error });
  }
}

/**
 * Generate an educational hint for a tactical proof goal
 */
export async function generateTacticHint(
  apiKey: GeneralLlmAccess,
  goalType: string,
  hypotheses: string[],
  availableDefinitions: string[],
): Promise<string> {
  if (!hasGeneralLlm(apiKey)) {
    throw MISSING_API_KEY_ERROR;
  }

  const hypothesesList =
    hypotheses.length > 0 ? hypotheses.join("\n") : "No hypotheses available";

  const definitionsList =
    availableDefinitions.length > 0
      ? availableDefinitions.join("\n")
      : "No definitions available";

  const prompt = `You are a proof assistant tutor for Pie tactical proofs.

Current Goal:
${goalType}

Available Hypotheses:
${hypothesesList}

Definitions in Scope:
${definitionsList}

The student is stuck on this proof goal. Provide a HINT about what tactic might help.

Guidelines:
- Suggest tactic categories (intro, elim, exact, exists) not exact syntax
- If elimination is relevant, mention WHAT to eliminate, not the full tactic
- Reference the goal structure to guide thinking
- Use blurred language: "Consider your hypothesis about..." not "Use elim-Nat n"
- Keep it to 1-2 sentences

Example hints:
- "Since your goal is a Pi type, you probably need to introduce a variable first."
- "Look at your hypothesis 'n : Nat'. What eliminator works with natural numbers?"
- "Your goal is a Sigma type - think about what two values you need to provide."
- "You have a hypothesis that looks like what you're trying to prove. Maybe you can use it directly?"
- "Consider eliminating one of your hypotheses to reveal more structure."

Your hint (1-2 sentences):`;

  try {
    return await callDeepSeek(apiKey, prompt);
  } catch (error: unknown) {
    const message = error instanceof Error ? error.message : String(error);
    throw new Error(`Failed to generate hint: ${message}`, { cause: error });
  }
}

/**
 * General hint generation function that routes based on request type
 */
export async function generateHint(
  apiKey: GeneralLlmAccess,
  request: HintRequest,
): Promise<string> {
  if (request.type === "todo") {
    if (!request.expectedType) {
      throw new Error("TODO hint requires expectedType");
    }
    const context = Array.isArray(request.context)
      ? request.context
      : formatSerializableContext(request.context);

    return generateTodoHint(
      apiKey,
      request.expectedType,
      context,
      request.availableDefinitions,
    );
  } else if (request.type === "tactic") {
    if (!request.goalInfo) {
      throw new Error("Tactic hint requires goalInfo");
    }
    return generateTacticHint(
      apiKey,
      request.goalInfo,
      request.hypotheses || [],
      request.availableDefinitions,
    );
  } else {
    throw new Error(`Unknown hint type: ${request.type}`);
  }
}

/**
 * Format SerializableContext for display in prompts
 */
function formatSerializableContext(ctx: SerializableContext): string[] {
  const formatted: string[] = [];

  for (const [name, entry] of ctx.entries()) {
    if (name.startsWith("_")) continue; // Skip internal variables

    if (Array.isArray(entry)) {
      const [tag, ...rest] = entry;
      if (tag === "free" && rest.length > 0) {
        // Free variable with type
        formatted.push(`${name} : ${rest[0]}`);
      } else if (tag === "def" && rest.length >= 2) {
        // Defined variable with type and value
        formatted.push(`${name} : ${rest[0]} = ${rest[1]}`);
      } else if (tag === "claim" && rest.length > 0) {
        // Claimed variable with type
        formatted.push(`${name} : ${rest[0]}`);
      }
    }
  }

  return formatted;
}

// ============================================
// Progressive Hint Generation (for Visual Prover)
// ============================================

import { CATEGORY_DESCRIPTIONS } from "./hint-types";

/**
 * Generate a progressive hint based on the current level.
 * Level 1 (category): Suggests which category of tactic to use
 * Level 2 (tactic): Suggests a specific tactic
 * Level 3 (full): Suggests tactic with parameters
 */
export async function generateProgressiveHint(
  apiKey: GeneralLlmAccess,
  request: ProgressiveHintRequest,
): Promise<ProgressiveHint> {
  if (!hasGeneralLlm(apiKey)) {
    throw MISSING_API_KEY_ERROR;
  }

  const contextSummary =
    request.context.length > 0
      ? request.context.map((c) => `${c.name} : ${c.type}`).join("\n")
      : "No context variables";

  const tacticsAvailable = request.availableTactics.join(", ");

  // Build prompt based on current level
  let prompt: string;
  let responseFormat: string;

  switch (request.currentLevel) {
    case "category":
      prompt = buildCategoryPrompt(
        request.goalType,
        contextSummary,
        tacticsAvailable,
      );
      responseFormat = "category";
      break;
    case "tactic":
      prompt = buildTacticPrompt(
        request.goalType,
        contextSummary,
        tacticsAvailable,
        request.previousHint?.category,
      );
      responseFormat = "tactic";
      break;
    case "full":
      prompt = buildFullPrompt(
        request.goalType,
        contextSummary,
        request.context,
        request.previousHint?.tacticType,
      );
      responseFormat = "full";
      break;
  }

  // Let failures propagate: the caller falls back to rule-based hints and
  // labels them as such, instead of attributing them to the General LLM.
  const text = await callDeepSeek(apiKey, prompt);
  return parseProgressiveHintResponse(
    text,
    request.currentLevel,
    responseFormat,
  );
}

/**
 * Build prompt for category-level hint
 */
function buildCategoryPrompt(
  goalType: string,
  context: string,
  tactics: string,
): string {
  return `You are a proof assistant for Pie, a dependently-typed language.

Goal type: ${goalType}
Context: ${context}
Available tactics: ${tactics}

Choose ONE category that would help prove this goal:
- introduction: For Pi types or when you have a direct value
- elimination: For using values from context (Nat, List, Either, etc.)
- constructor: For Pair/Sigma types or Either (left/right)
- application: For applying functions/lemmas

Respond with JSON only:
{"category": "<category>", "explanation": "<1 sentence why>", "confidence": <0.0-1.0>}`;
}

/**
 * Build prompt for tactic-level hint
 */
function buildTacticPrompt(
  goalType: string,
  context: string,
  tactics: string,
  category?: TacticCategory,
): string {
  const categoryFilter = category ? `Focus on ${category} tactics.` : "";

  return `You are a proof assistant for Pie.

Goal type: ${goalType}
Context: ${context}
Available tactics: ${tactics}
${categoryFilter}

Choose ONE specific tactic that would help.
Respond with JSON only:
{"tacticType": "<tactic>", "explanation": "<1 sentence why>", "confidence": <0.0-1.0>}`;
}

/**
 * Build prompt for full hint with parameters
 */
function buildFullPrompt(
  goalType: string,
  context: string,
  _contextVars: Array<{ name: string; type: string }>,
  tacticType?: string,
): string {
  const tacticFocus = tacticType
    ? `The suggested tactic is: ${tacticType}`
    : "";

  return `You are a proof assistant for Pie.

Goal type: ${goalType}
Context: ${context}
${tacticFocus}

Provide the complete tactic application with parameters.
For intro: specify the variable name to introduce
For elimNat/elimList/etc: specify which context variable to eliminate
For exact: specify the expression

Respond with JSON only:
{"tacticType": "<tactic>", "parameters": {"variableName": "<name>"} or {"expression": "<expr>"}, "explanation": "<how to apply>", "confidence": <0.0-1.0>}`;
}

/**
 * Parse the AI response into a ProgressiveHint
 */
function parseProgressiveHintResponse(
  response: string,
  level: HintLevel,
  _format: string,
): ProgressiveHint {
  try {
    // Extract JSON from response (might have markdown code blocks)
    const jsonMatch = response.match(/\{[\s\S]*\}/);
    if (!jsonMatch) {
      throw new Error("No JSON found in response");
    }

    const parsed = JSON.parse(jsonMatch[0]);

    return {
      level,
      category: parsed.category as TacticCategory,
      tacticType: toProtocolTacticType(parsed.tacticType),
      parameters: parsed.parameters,
      explanation: parsed.explanation || "Consider this approach.",
      confidence:
        typeof parsed.confidence === "number" ? parsed.confidence : 0.7,
    };
  } catch {
    // Return a generic hint if parsing fails
    return {
      level,
      explanation: response.slice(0, 200),
      confidence: 0.5,
    };
  }
}

/**
 * Generate a rule-based hint when AI is unavailable
 * Uses simple pattern matching on goal types
 */
export function generateRuleBasedHint(
  request: ProgressiveHintRequest,
): ProgressiveHint {
  const { goalType, context, currentLevel, previousHint } = request;

  // Analyze goal type structure
  const isPiType =
    goalType.startsWith("(Π") ||
    goalType.startsWith("(Pi") ||
    goalType.includes("→");
  const isSigmaType =
    goalType.startsWith("(Σ") || goalType.startsWith("(Sigma");
  const isPairType = goalType.startsWith("(Pair");
  const isEitherType = goalType.startsWith("(Either");

  // Check context for useful variables
  const hasNatInContext = context.some(
    (c) => c.type === "Nat" || c.type.includes("Nat"),
  );
  const hasListInContext = context.some((c) => c.type.startsWith("(List"));
  const hasEitherInContext = context.some((c) => c.type.startsWith("(Either"));
  const hasAbsurdInContext = context.some((c) => c.type === "Absurd");

  // Find matching context variable for exact
  const matchingContextVar = context.find((c) => c.type === goalType);

  switch (currentLevel) {
    case "category": {
      let category: TacticCategory;
      let explanation: string;
      let confidence = 0.8;

      if (isPiType) {
        category = "introduction";
        explanation = CATEGORY_DESCRIPTIONS.introduction;
      } else if (isPairType || isSigmaType) {
        category = "constructor";
        explanation =
          "Your goal is a pair/sigma type. You need to provide both components.";
      } else if (isEitherType) {
        category = "constructor";
        explanation = "Your goal is an Either type. Choose left or right.";
      } else if (hasAbsurdInContext) {
        category = "elimination";
        explanation = "You have Absurd in context - you can prove anything!";
        confidence = 0.95;
      } else if (matchingContextVar) {
        category = "introduction";
        explanation = `You have "${matchingContextVar.name}" in context with the exact type you need.`;
        confidence = 0.9;
      } else if (hasNatInContext || hasListInContext || hasEitherInContext) {
        category = "elimination";
        explanation = CATEGORY_DESCRIPTIONS.elimination;
      } else {
        category = "introduction";
        explanation = "Try introducing a value or using exact.";
        confidence = 0.6;
      }

      return { level: "category", category, explanation, confidence };
    }

    case "tactic": {
      const category = previousHint?.category;
      let tacticType: string;
      let explanation: string;
      let confidence = 0.75;

      if (category === "introduction" || !category) {
        if (isPiType) {
          tacticType = "intro";
          explanation =
            "Use intro to introduce the function parameter into context.";
        } else if (matchingContextVar) {
          tacticType = "exact";
          explanation = `Use exact with "${matchingContextVar.name}" from your context.`;
          confidence = 0.9;
        } else {
          tacticType = "exact";
          explanation = "Provide the exact term that has this type.";
          confidence = 0.6;
        }
      } else if (category === "elimination") {
        if (hasAbsurdInContext) {
          tacticType = "elimAbsurd";
          explanation = "Eliminate Absurd to prove your goal.";
          confidence = 0.95;
        } else if (hasNatInContext) {
          tacticType = "elimNat";
          explanation = "Use induction on a Nat variable.";
        } else if (hasListInContext) {
          tacticType = "elimList";
          explanation = "Use induction on a List variable.";
        } else if (hasEitherInContext) {
          tacticType = "elimEither";
          explanation = "Case split on an Either variable.";
        } else {
          tacticType = "elimNat";
          explanation = "Consider elimination on a context variable.";
          confidence = 0.5;
        }
      } else if (category === "constructor") {
        if (isPairType || isSigmaType) {
          tacticType = "split";
          explanation = "Split the pair goal into two subgoals.";
        } else if (isEitherType) {
          tacticType = "left";
          explanation = "Choose left or right for the Either type.";
          confidence = 0.5; // Could be either
        } else {
          tacticType = "split";
          explanation = "Use a constructor tactic.";
          confidence = 0.5;
        }
      } else {
        tacticType = "apply";
        explanation = "Apply a function from context.";
        confidence = 0.5;
      }

      return {
        level: "tactic",
        category,
        tacticType,
        explanation,
        confidence,
      };
    }

    case "full": {
      const tacticType = previousHint?.tacticType || "intro";
      let parameters: Record<string, string>;
      let explanation: string;
      let confidence = 0.7;

      switch (tacticType) {
        case "intro": {
          // Extract variable name from Pi type using the parser
          let varName = "x";
          try {
            const parsed = Parser.parsePie(goalType);
            if (parsed instanceof Pi && parsed.binders.length > 0) {
              varName = parsed.binders[0].binder.varName;
            }
          } catch {
            // If parsing fails, fall back to default "x"
          }
          parameters = { variableName: varName };
          explanation = `Introduce "${varName}" into the context.`;
          break;
        }
        case "exact": {
          if (matchingContextVar) {
            parameters = { expression: matchingContextVar.name };
            explanation = `Use ${matchingContextVar.name} directly.`;
            confidence = 0.9;
          } else {
            parameters = { expression: "" };
            explanation = "Provide the expression that has this type.";
            confidence = 0.4;
          }
          break;
        }
        case "elimNat": {
          const natVar = context.find((c) => c.type === "Nat");
          if (natVar) {
            parameters = { variableName: natVar.name };
            explanation = `Perform induction on ${natVar.name}.`;
            confidence = 0.85;
          } else {
            parameters = { variableName: "n" };
            explanation = "Choose which Nat to eliminate.";
            confidence = 0.4;
          }
          break;
        }
        case "elimList": {
          const listVar = context.find((c) => c.type.startsWith("(List"));
          if (listVar) {
            parameters = { variableName: listVar.name };
            explanation = `Perform induction on ${listVar.name}.`;
            confidence = 0.85;
          } else {
            parameters = { variableName: "xs" };
            explanation = "Choose which List to eliminate.";
            confidence = 0.4;
          }
          break;
        }
        case "elimEither": {
          const eitherVar = context.find((c) => c.type.startsWith("(Either"));
          if (eitherVar) {
            parameters = { variableName: eitherVar.name };
            explanation = `Case split on ${eitherVar.name}.`;
            confidence = 0.85;
          } else {
            parameters = { variableName: "e" };
            explanation = "Choose which Either to eliminate.";
            confidence = 0.4;
          }
          break;
        }
        case "elimAbsurd": {
          const absurdVar = context.find((c) => c.type === "Absurd");
          if (absurdVar) {
            parameters = { variableName: absurdVar.name };
            explanation = `Eliminate ${absurdVar.name} to prove anything.`;
            confidence = 0.95;
          } else {
            parameters = { variableName: "abs" };
            explanation = "Eliminate Absurd.";
            confidence = 0.4;
          }
          break;
        }
        case "split":
          parameters = {};
          explanation = "Split into two subgoals.";
          break;
        case "left":
          parameters = {};
          explanation = "Choose the left case.";
          confidence = 0.5;
          break;
        case "right":
          parameters = {};
          explanation = "Choose the right case.";
          confidence = 0.5;
          break;
        default:
          parameters = {};
          explanation = `Apply ${tacticType}.`;
          confidence = 0.5;
      }

      return {
        level: "full",
        category: previousHint?.category,
        tacticType,
        parameters,
        explanation,
        confidence,
      };
    }
  }
}

/**
 * Get the next hint level
 */
export function getNextHintLevel(current: HintLevel): HintLevel {
  switch (current) {
    case "category":
      return "tactic";
    case "tactic":
      return "full";
    case "full":
      return "full"; // Already at max level
  }
}

// ============================================
// LoRA-powered hint explanation (DeepSeek explains a known tactic)
// ============================================

/**
 * Map LoRA output tactic names (kebab-case) to protocol TacticType (camelCase).
 * LoRA outputs e.g. "elim-Nat" but the protocol uses "elimNat".
 */
const TACTIC_NAME_TO_PROTOCOL: Record<string, string> = {
  "elim-Nat": "elimNat",
  "elim-List": "elimList",
  "elim-Vec": "elimVec",
  "elim-Either": "elimEither",
  "elim-Equal": "elimEqual",
  "elim-Absurd": "elimAbsurd",
  "ind-Nat": "elimNat",
  "ind-nat": "elimNat",
  "ind-List": "elimList",
  "ind-list": "elimList",
  "ind-Vec": "elimVec",
  "ind-Either": "elimEither",
  "ind-equal": "elimEqual",
  "ind-Equal": "elimEqual",
  "ind-Absurd": "elimAbsurd",
  "go-Left": "left",
  "go-Right": "right",
  "split-Pair": "split",
};

/** The protocol tactic a model names, or undefined: a model can name one that a hint cannot apply, or that does not exist. */
function toProtocolTacticType(head: unknown): string | undefined {
  if (typeof head !== "string") return undefined;
  const type = Object.hasOwn(TACTIC_NAME_TO_PROTOCOL, head) ? TACTIC_NAME_TO_PROTOCOL[head] : head;
  return Object.hasOwn(TACTIC_REQUIREMENTS, type) ? type : undefined;
}

/** Split an argument string at top-level whitespace, keeping parenthesized forms whole. */
function splitArguments(tacticArgs: string): string[] {
  const args: string[] = [];
  let depth = 0;
  let current = "";
  for (const char of tacticArgs) {
    if (char === "(") depth++;
    if (char === ")") depth--;
    if (depth === 0 && /\s/.test(char)) {
      if (current) args.push(current);
      current = "";
    } else {
      current += char;
    }
  }
  if (current) args.push(current);
  return args;
}

/** Put a predicted tactic's arguments under the parameters the protocol expects for that tactic. */
function hintParameters(protocolType: string | undefined, tacticArgs: string): Record<string, string> | undefined {
  if (!protocolType) return undefined;
  const requirement = (TACTIC_REQUIREMENTS as Record<string, { variableName?: boolean; expression?: boolean }>)[protocolType];
  if (!requirement) return undefined;
  const [first, ...rest] = splitArguments(tacticArgs);
  if (protocolType === "exists") {
    return rest.length > 0 ? { expression: first, variableName: rest[0] } : { expression: first };
  }
  if (requirement.expression !== undefined) return { expression: tacticArgs };
  if (requirement.variableName === undefined) return undefined;
  return rest.length > 0 ? { variableName: first, expression: rest.join(" ") } : { variableName: first };
}

/** Request for explaining a LoRA-predicted tactic at a specific level. */
export interface ExplainTacticRequest {
  /** The full tactic string predicted by LoRA (e.g. "elim-Nat n") */
  predictedTactic: string;
  /** The tactic category (derived from tactic head) */
  tacticCategory: string;
  /** Goal type being proved */
  goalType: string;
  /** Context variables */
  context: Array<{ name: string; type: string }>;
  /** Which level of explanation to produce */
  level: HintLevel;
  /** Formatted proof state matching LoRA training format (Definitions + Local variables + Goal) */
  proofStateText?: string;
}

/**
 * Explain a LoRA-predicted tactic using DeepSeek.
 *
 * DeepSeek sees the full prediction at every level but is prompted to
 * reveal information progressively:
 * - category: explain why this category of approach is appropriate
 * - tactic: reveal and explain the specific tactic type
 * - full: reveal and explain the complete tactic with parameters
 */
export async function explainTactic(
  apiKey: GeneralLlmAccess,
  request: ExplainTacticRequest,
): Promise<ProgressiveHint> {
  if (!hasGeneralLlm(apiKey)) {
    // No API key — return a simple fallback explanation
    return buildFallbackExplanation(request);
  }

  const contextSummary =
    request.context.length > 0
      ? request.context.map((c) => `${c.name} : ${c.type}`).join("\n")
      : "No context variables";

  const prompt = buildExplainPrompt(request, contextSummary);

  try {
    const text = await callDeepSeek(apiKey, prompt, 'explanation');

    const parsed = parseExplainResponse(text, request);
    return parsed;
  } catch {
    // Fall back to a simple explanation without DeepSeek
    return buildFallbackExplanation(request);
  }
}

function buildExplainPrompt(
  request: ExplainTacticRequest,
  contextSummary: string,
): string {
  const { predictedTactic, tacticCategory, goalType, level, proofStateText } = request;

  const proofStateSection = proofStateText
    ? `Current proof state:\n${proofStateText}`
    : `Goal type: ${goalType}\nContext variables:\n${contextSummary}`;

  const base =
    `You are an educational proof assistant for Pie (from "The Little Typer").\n` +
    `A student who is NEW to type theory is working on a proof and needs a hint.\n` +
    `The correct next tactic is: ${predictedTactic}\n\n` +
    `${proofStateSection}\n\n` +
    `IMPORTANT: The student may not know Pie syntax or type theory jargon.\n` +
    `Always explain in PLAIN ENGLISH first, then connect to Pie syntax.\n` +
    `Use phrases like "for all", "there exists", "either...or", "equals"\n` +
    `instead of "Pi type", "Sigma type", "Either type", "equality type".\n\n`;

  switch (level) {
    case "category":
      return (
        base +
        `Your job: explain only the CATEGORY of approach needed.\n` +
        `Do NOT reveal the specific tactic name or its parameters.\n\n` +
        `Categories:\n` +
        `- introduction: we need to assume a variable or provide a direct value\n` +
        `- elimination: we need to analyze or break down something we already know\n` +
        `- constructor: we need to build a compound value (a pair, or choose left/right)\n` +
        `- application: we need to use a known fact or function\n\n` +
        `Start by saying what the goal means in plain English, then suggest the approach.\n` +
        `Example: "This goal says 'for all natural numbers n, ...' — it makes a universal\n` +
        `claim. To prove a universal claim, we assume we have an arbitrary n and prove the\n` +
        `rest. In Pie, this is an introduction step."\n\n` +
        `Respond with JSON only:\n` +
        `{"category": "${tacticCategory}", "explanation": "<1-2 sentences, plain English first>", "confidence": <0.0-1.0>}`
      );

    case "tactic": {
      const tacticHead = predictedTactic.trim().split(/\s+/)[0];
      return (
        base +
        `The student already knows the category is "${tacticCategory}".\n` +
        `Now reveal the specific tactic "${tacticHead}" (but do NOT reveal its parameters).\n\n` +
        `Explain the concept in plain English FIRST, then name the Pie tactic. Examples:\n` +
        `- "We need to prove this by induction on n — handling the base case (n = 0) and the\n` +
        `  step case separately. In Pie, this is the elim-Nat tactic."\n` +
        `- "Since this is a universal statement ('for all n...'), we introduce n as a given.\n` +
        `  In Pie, this is the intro tactic."\n` +
        `- "We have a value that is 'either A or B', so we consider both cases.\n` +
        `  In Pie, this is elim-Either."\n\n` +
        `Respond with JSON only:\n` +
        `{"tacticType": "${tacticHead}", "explanation": "<1-2 sentences, concept first then Pie syntax>", "confidence": <0.0-1.0>}`
      );
    }

    case "full":
      return (
        base +
        `Now reveal the complete tactic with parameters: ${predictedTactic}\n\n` +
        `Explain what each part means in plain English. Reference the proof state to\n` +
        `explain WHY specific arguments are used. Examples:\n` +
        `- "exact (add1-even->odd n-1 x)": "We already proved that adding 1 to an even\n` +
        `  number gives an odd number (add1-even->odd). We apply it to n-1 (our natural\n` +
        `  number) and x (our proof that n-1 is even). In Pie: exact (add1-even->odd n-1 x)."\n` +
        `- "elim-Nat n": "We prove this by induction on n. The base case handles n = 0,\n` +
        `  and the step case assumes the result for n-1 and proves it for n + 1.\n` +
        `  In Pie: elim-Nat n."\n\n` +
        `Respond with JSON only:\n` +
        `{"tacticType": "<name>", "parameters": {<params as key-value>}, ` +
        `"explanation": "<2-3 sentences: plain English meaning, then Pie syntax>", "confidence": <0.0-1.0>}`
      );
  }
}

function parseExplainResponse(
  response: string,
  request: ExplainTacticRequest,
): ProgressiveHint {
  try {
    const jsonMatch = response.match(/\{[\s\S]*\}/);
    if (!jsonMatch) {
      throw new Error("No JSON found in response");
    }

    const parsed = JSON.parse(jsonMatch[0]);
    const tacticHead = request.predictedTactic.trim().split(/\s+/)[0];
    const tacticArgs = request.predictedTactic.trim().split(/\s+/).slice(1).join(" ");

    const hint: ProgressiveHint = {
      level: request.level,
      explanation: parsed.explanation || "Consider this approach.",
      explanationSource: typeof parsed.explanation === "string" && parsed.explanation.trim()
        ? "deepseek" : "template",
      confidence:
        typeof parsed.confidence === "number" ? parsed.confidence : 0.9,
    };

    // Always set category (derived from LoRA, not from DeepSeek's text)
    hint.category = request.tacticCategory as TacticCategory;

    if (request.level === "tactic" || request.level === "full") {
      hint.tacticType = toProtocolTacticType(tacticHead);
    }

    if (request.level === "full" && tacticArgs) {
      // Always derive parameters from the LoRA tactic string (authoritative),
      // not from DeepSeek's JSON which may use arbitrary key names like "proofTerm".
      const parameters = hintParameters(toProtocolTacticType(tacticHead), tacticArgs);
      if (parameters) {
        hint.parameters = parameters;
      }
    }

    return hint;
  } catch {
    return buildFallbackExplanation(request);
  }
}

/**
 * Build a simple explanation when DeepSeek is unavailable.
 * Uses the LoRA prediction to provide a structured hint.
 */
function buildFallbackExplanation(
  request: ExplainTacticRequest,
): ProgressiveHint {
  const tacticHead = request.predictedTactic.trim().split(/\s+/)[0];
  const protocolType = toProtocolTacticType(tacticHead);
  const tacticArgs = request.predictedTactic.trim().split(/\s+/).slice(1).join(" ");
  const category = request.tacticCategory as TacticCategory;

  switch (request.level) {
    case "category":
      return {
        level: "category",
        category,
        explanation: CATEGORY_DESCRIPTIONS[category] || `Consider a ${category} approach.`,
        explanationSource: "template",
        confidence: 0.9,
      };
    case "tactic":
      return {
        level: "tactic",
        category,
        tacticType: protocolType,
        explanation: `Use the ${protocolType ?? tacticHead} tactic for this goal.`,
        explanationSource: "template",
        confidence: 0.9,
      };
    case "full": {
      const params: Record<string, string> = (tacticArgs && hintParameters(protocolType, tacticArgs)) || {};
      return {
        level: "full",
        category,
        tacticType: protocolType,
        parameters: params,
        explanation: `Apply ${request.predictedTactic}.`,
        explanationSource: "template",
        confidence: 0.9,
      };
    }
  }
}
