import type { TacticType } from "@pie/protocol";

/**
 * Tactic metadata for the palette
 */
export interface TacticInfo {
  type: TacticType;
  /** The name in a proof script. */
  displayName: string;
  description: string;
  category: TacticCategory;
  /** The expression the tactic takes, for its input. */
  argument?: { label: string; placeholder: string };
}

export type TacticCategory =
  | "introduction"
  | "elimination"
  | "constructor"
  | "application"
  | "placeholder";

/**
 * Catalog of all available tactics
 */
export const TACTICS: TacticInfo[] = [
  // Introduction tactics
  {
    type: "intro",
    displayName: "intro",
    description: "Introduce a variable from a Pi type into the context",
    category: "introduction",
  },
  {
    type: "exact",
    displayName: "exact",
    description: "Provide an exact term that matches the goal type",
    category: "introduction",
    argument: { label: "Expression", placeholder: "(same n)" },
  },
  {
    type: "exists",
    displayName: "exists",
    description: "Provide a witness for a Sigma (existential) type",
    category: "introduction",
    argument: { label: "Witness", placeholder: "0" },
  },

  // Constructor tactics (for sum types)
  {
    type: "split",
    displayName: "split-Pair",
    description: "Split a Pair goal into two subgoals",
    category: "constructor",
  },
  {
    type: "left",
    displayName: "go-Left",
    description: "Construct a left injection for Either type",
    category: "constructor",
  },
  {
    type: "right",
    displayName: "go-Right",
    description: "Construct a right injection for Either type",
    category: "constructor",
  },

  // Elimination tactics
  {
    type: "elimNat",
    displayName: "elim-Nat",
    description: "Eliminate a Nat by induction (base case + step case)",
    category: "elimination",
  },
  {
    type: "elimList",
    displayName: "elim-List",
    description: "Eliminate a List by induction (nil case + cons case)",
    category: "elimination",
  },
  {
    type: "elimVec",
    displayName: "elim-Vec",
    description: "Eliminate a Vec by induction",
    category: "elimination",
  },
  {
    type: "elimEither",
    displayName: "elim-Either",
    description: "Eliminate an Either by case analysis",
    category: "elimination",
  },
  {
    type: "elimEqual",
    displayName: "elim-Equal",
    description: "Eliminate an equality proof by substitution",
    category: "elimination",
  },
  {
    type: "elimAbsurd",
    displayName: "elim-Absurd",
    description: "Eliminate Absurd (false) to prove anything",
    category: "elimination",
  },

  // Application tactics
  {
    type: "apply",
    displayName: "apply",
    description: "Apply a function or lemma to the goal",
    category: "application",
    argument: { label: "Function or theorem", placeholder: "add1-fn" },
  },

  // Equality tactics
  {
    type: "symm",
    displayName: "symm",
    description: "Swap the sides of an equality goal: (= A x y) becomes (= A y x)",
    category: "application",
  },
  {
    type: "trans",
    displayName: "trans",
    description: "Chain equalities through a middle term (transitivity)",
    category: "application",
    argument: { label: "Middle term", placeholder: "(+ n 0)" },
  },
  {
    type: "cong",
    displayName: "cong",
    description: "Apply a function to both sides of an equality (congruence)",
    category: "application",
    argument: { label: "Equality proof and function", placeholder: "ih (+ 1)" },
  },
  {
    type: "rewrite",
    displayName: "rewrite",
    description: "Rewrite the goal using an equality proof",
    category: "application",
    argument: { label: "Equality proof", placeholder: "ih" },
  },
  {
    type: "todo",
    displayName: "todo",
    description: "Leave the goal open with a TODO hole, to come back to it later",
    category: "placeholder",
  },
];

// Completeness check: every TacticType from the protocol must appear in TACTICS.
// Enforced at test time by frontend-architecture.test.ts.

export function getTactic(type: TacticType): TacticInfo {
  return TACTICS.find((t) => t.type === type)!;
}

/**
 * Get tactics grouped by category
 */
export function getTacticsByCategory(): Record<TacticCategory, TacticInfo[]> {
  return {
    introduction: TACTICS.filter((t) => t.category === "introduction"),
    constructor: TACTICS.filter((t) => t.category === "constructor"),
    elimination: TACTICS.filter((t) => t.category === "elimination"),
    application: TACTICS.filter((t) => t.category === "application"),
    placeholder: TACTICS.filter((t) => t.category === "placeholder"),
  };
}

/**
 * Category display names
 */
export const CATEGORY_NAMES: Record<TacticCategory, string> = {
  introduction: "Introduction",
  constructor: "Constructors",
  elimination: "Elimination",
  application: "Application",
  placeholder: "Placeholder",
};
