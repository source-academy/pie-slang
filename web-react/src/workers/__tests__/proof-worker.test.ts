import { describe, expect, it } from "vitest";
import { proofWorkerAPI as worker } from "../proof-worker";

const SOURCE = `(claim one Nat)
(define one 1)
(claim open Nat)
(claim same-one (= Nat one one))
(define-tactically same-one ((exact (same one))))
(claim broken Nat)
(define-tactically broken ((exact 'atom)))
(claim id (Pi ((n Nat)) Nat))
(claim later Nat)
(define later 2)`;

describe("scanFile", () => {
  it("sorts the declarations into definitions, theorems and open claims", async () => {
    const { definitions, theorems, claims } = await worker.scanFile(SOURCE);
    expect(definitions).toEqual([
      { name: "one", type: "Nat", kind: "definition" },
      { name: "later", type: "Nat", kind: "definition" },
    ]);
    expect(theorems.map((entry) => entry.name)).toEqual(["same-one"]);
    expect(claims.map((entry) => entry.name)).toEqual(["open", "broken", "id"]);
  });

  it("keeps a claim open while its proof script still has a TODO", async () => {
    const { theorems, claims } = await worker.scanFile(
      "(claim sketch (Pi ((n Nat)) Nat))\n(define-tactically sketch ((intro n) (exact TODO)))\n" +
      "(claim done Nat)\n(define-tactically done ((exact 1)))",
    );
    expect(theorems.map((entry) => entry.name)).toEqual(["done"]);
    expect(claims).toEqual([{ name: "sketch", type: "(Π (n Nat) Nat)", kind: "claim", hasTodo: true }]);
  });

  it("finds nothing in an empty source", async () => {
    expect(await worker.scanFile("")).toEqual({ definitions: [], theorems: [], claims: [] });
  });

  it("rejects a source that does not parse, instead of finding nothing in it", async () => {
    await expect(worker.scanFile(`${SOURCE}\n(claim x`)).rejects.toThrow();
    await expect(worker.scanFile(`${SOURCE}\n(claim x)`)).rejects.toThrow("Missing argument");
  });

  it("still lists every claim while one type or definition does not check", async () => {
    const { claims } = await worker.scanFile("(claim a (Lst Nat))\n(claim b Nat)\n(define b x)\n(claim c Nat)");
    expect(claims.map((entry) => entry.name)).toEqual(["a", "b", "c"]);
  });
});

describe("a proof session", () => {
  it("knows only what is defined or proved before the claim", async () => {
    const { globalContext, proofTree } = await worker.startSession(SOURCE, "id");
    expect(globalContext.definitions.map((entry) => entry.name)).toEqual(["one"]);
    expect(globalContext.theorems.map((entry) => entry.name)).toEqual(["same-one"]);
    const names = proofTree.root.goal.context.map((entry) => entry.name);
    expect(names).not.toContain("open");
    expect(names).not.toContain("later");
  });

  it("can prove a claim again that already has a proof", async () => {
    const { proofTree } = await worker.startSession(SOURCE, "same-one");
    expect(proofTree.isComplete).toBe(false);
  });

  it("proves a claim step by step", async () => {
    const { sessionId, proofTree } = await worker.startSession(SOURCE, "id");
    const intro = await worker.applyTactic(sessionId, proofTree.root.goal.id, "intro", { variableName: "n" });
    expect(intro.success).toBe(true);
    const exact = await worker.applyTactic(sessionId, intro.proofTree.currentGoalId!, "exact", { expression: "n" });
    expect(exact).toMatchObject({ success: true, proofTree: { isComplete: true } });
  });

  it("answers a failed tactic with the unchanged tree and the reason", async () => {
    const { sessionId, proofTree } = await worker.startSession(SOURCE, "id");
    const goalId = proofTree.root.goal.id;
    expect(await worker.applyTactic(sessionId, goalId, "exact")).toMatchObject({
      success: false,
      proofTree,
      error: "exact tactic requires an expression parameter",
    });
    expect(await worker.applyTactic(sessionId, goalId, "apply", { expression: "(foo" })).toMatchObject({
      success: false,
      error: "Could not read the arguments of apply: Syntax error: Unexpected EOF",
    });
  });

  it("is gone once closed", async () => {
    const { sessionId } = await worker.startSession(SOURCE, "id");
    worker.closeSession(sessionId);
    expect(worker.getProofTree(sessionId)).toBeNull();
    expect(await worker.applyTactic(sessionId, "goal_0", "intro")).toMatchObject({
      success: false,
      error: `Session not found: ${sessionId}`,
    });
  });

  it("leaves a goal open with a hole that the source accepts", async () => {
    const { sessionId, proofTree } = await worker.startSession("(claim a Nat)", "a");
    const { success, proofTree: after } = await worker.applyTactic(sessionId, proofTree.root.goal.id, "todo");
    expect(success).toBe(true);
    expect(after.root.completedBy?.displayString).toBe("exact TODO");
    const { theorems, claims } = await worker.scanFile("(claim a Nat)(define-tactically a ((exact TODO)))");
    expect(theorems).toHaveLength(0);
    expect(claims.map((entry) => entry.hasTodo)).toEqual([true]);
  });
});
