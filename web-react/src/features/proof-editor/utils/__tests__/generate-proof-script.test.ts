import { describe, it, expect } from "vitest";
import { generateProofScript } from "../generate-proof-script";
import type { ProofTree, AppliedTactic } from "@pie/protocol";

function at(type: string, display: string): AppliedTactic {
  return { tacticType: type as AppliedTactic["tacticType"], params: {}, displayString: display };
}

function goal(id: string, isComplete = false) {
  return { id, type: "(-> Nat Nat)", context: [], isComplete, isCurrent: false };
}

describe("generateProofScript", () => {
  it("generates script for a single leaf proof", () => {
    const tree: ProofTree = {
      root: {
        goal: goal("g0", true),
        children: [],
        completedBy: at("exact", "exact zero"),
      },
      isComplete: true,
      currentGoalId: null,
    };

    const script = generateProofScript(tree, "my-thm");
    expect(script).toContain("(define-tactically my-thm");
    expect(script).toContain("(exact zero)");
  });

  it("generates linear proof (sequential tactics)", () => {
    const tree: ProofTree = {
      root: {
        goal: goal("g0"),
        children: [
          {
            goal: goal("g1", true),
            children: [],
            completedBy: at("exact", "exact n"),
          },
        ],
        appliedTactic: at("intro", "intro n"),
      },
      isComplete: true,
      currentGoalId: null,
    };

    expect(generateProofScript(tree, "my-thm")).toBe(
      ["(define-tactically my-thm", "  ((intro n)", "   (exact n)))"].join("\n"),
    );
  });

  it("generates branching proof with then blocks", () => {
    const tree: ProofTree = {
      root: {
        goal: goal("g0"),
        children: [
          {
            goal: goal("g1", true),
            children: [],
            completedBy: at("exact", "exact zero"),
          },
          {
            goal: goal("g2", true),
            children: [],
            completedBy: at("exact", "exact (add1 n-1)"),
          },
        ],
        appliedTactic: at("elimNat", "elim-Nat n"),
      },
      isComplete: true,
      currentGoalId: null,
    };

    expect(generateProofScript(tree, "ind-thm")).toBe(
      [
        "(define-tactically ind-thm",
        "  ((elim-Nat n)",
        "   (then",
        "     (exact zero))",
        "   (then",
        "     (exact (add1 n-1)))))",
      ].join("\n"),
    );
  });

  it("adds placeholder comment for incomplete branches", () => {
    const tree: ProofTree = {
      root: {
        goal: goal("g0"),
        children: [
          { goal: goal("g1"), children: [] },
          { goal: goal("g2"), children: [] },
        ],
        appliedTactic: at("elimNat", "elim-Nat n"),
      },
      isComplete: false,
      currentGoalId: "g1",
    };

    expect(generateProofScript(tree, "wip-thm")).toBe(
      [
        "(define-tactically wip-thm",
        "  ((elim-Nat n)",
        "   (then",
        "     ; TODO: complete this branch",
        "   )",
        "   (then",
        "     ; TODO: complete this branch",
        "   )))",
      ].join("\n"),
    );
  });
});
