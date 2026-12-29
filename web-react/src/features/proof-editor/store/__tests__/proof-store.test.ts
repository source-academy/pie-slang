import { describe, it, expect, beforeEach } from "vitest";
import { isValidConnection, useProofStore } from "../proof-store";
import type { ProofTree, AppliedTactic } from "@pie/protocol";

function at(type: string, display: string): AppliedTactic {
  return { tacticType: type as AppliedTactic["tacticType"], params: {}, displayString: display };
}

function goal(id: string, isComplete = false, isCurrent = false) {
  return { id, type: "(-> Nat Nat)", context: [], isComplete, isCurrent };
}

// Helper to build a simple proof tree
function simpleTree(opts?: { complete?: boolean }): ProofTree {
  const complete = opts?.complete ?? false;
  return {
    root: {
      goal: goal("g0", complete),
      children: complete
        ? []
        : [
            { goal: goal("g1", false, true), children: [] },
          ],
      ...(complete
        ? { completedBy: at("exact", "exact zero") }
        : { appliedTactic: at("intro", "intro n") }),
      isSubtreeComplete: complete,
    },
    isComplete: complete,
    currentGoalId: complete ? null : "g1",
  };
}

function branchingTree(): ProofTree {
  return {
    root: {
      goal: goal("g0"),
      children: [
        {
          goal: goal("g1", true),
          children: [],
          completedBy: at("exact", "exact zero"),
          isSubtreeComplete: true,
        },
        {
          goal: goal("g2", false, true),
          children: [],
        },
      ],
      appliedTactic: at("elimNat", "elim-Nat n"),
      isSubtreeComplete: false,
    },
    isComplete: false,
    currentGoalId: "g2",
  };
}

describe("proof-store", () => {
  beforeEach(() => {
    useProofStore.getState().reset();
  });

  describe("syncFromWorker", () => {
    it("produces correct nodes and edges from a simple tree", () => {
      const store = useProofStore.getState();
      store.syncFromWorker(simpleTree(), "session-1", "my-thm");

      const { nodes, edges, sessionId } = useProofStore.getState();

      expect(sessionId).toBe("session-1");

      const goalNodes = nodes.filter((n) => n.type === "goal");
      const tacticNodes = nodes.filter((n) => n.type === "tactic");
      expect(goalNodes.length).toBeGreaterThanOrEqual(1);
      // intro creates children, so there should be a tactic node
      expect(tacticNodes.length).toBe(1);
      expect(edges.length).toBeGreaterThan(0);
    });

    it("sets isComplete from the proof tree", () => {
      const store = useProofStore.getState();
      store.syncFromWorker(simpleTree({ complete: true }), "s1", "thm");
      expect(useProofStore.getState().isComplete).toBe(true);
    });

    it("stores claimName", () => {
      const store = useProofStore.getState();
      store.syncFromWorker(simpleTree(), "s1", "my-claim");
      expect(useProofStore.getState().claimName).toBe("my-claim");
    });
  });

  describe("positions", () => {
    const positionOf = (id: string) =>
      useProofStore.getState().nodes.find((n) => n.id === id)?.position;

    function drag(id: string) {
      useProofStore.getState().onNodesChange([
        { type: "position", id, position: { x: 999, y: 999 }, dragging: false },
      ]);
    }

    it("keeps a dragged node in place while its proof goes on", () => {
      const store = useProofStore.getState();
      store.syncFromWorker(simpleTree(), "s1", "a");
      drag("g0");
      store.syncFromWorker(branchingTree(), "s1");
      expect(positionOf("g0")).toEqual({ x: 999, y: 999 });
    });

    it("moves dragged nodes back to the layout, and keeps the other nodes", () => {
      const store = useProofStore.getState();
      store.syncFromWorker(simpleTree(), "s1", "a");
      const laidOut = positionOf("g0");
      const loose = store.addTacticNode(
        { kind: "tactic", tacticType: "exact", displayName: "exact", parameters: {}, status: "incomplete" },
        { x: 5, y: 5 },
      );
      drag("g0");

      store.clearManualPositions();
      expect(positionOf("g0")).toEqual(laidOut);
      expect(positionOf(loose)).toEqual({ x: 5, y: 5 });
      expect(useProofStore.getState().manualPositions.size).toBe(0);
    });

    it.each(["a", "b"])("does not carry a dragged position into a new proof, of claim %s", (claim) => {
      const store = useProofStore.getState();
      store.syncFromWorker(simpleTree(), "s1", "a");
      const laidOut = positionOf("g0");
      drag("g0");
      store.syncFromWorker(simpleTree(), "s2", claim);
      expect(positionOf("g0")).toEqual(laidOut);
    });
  });

  describe("branch collapse", () => {
    it("collapses a finished branch, but not again after the user expands it", () => {
      const store = useProofStore.getState();
      store.syncFromWorker(branchingTree(), "s1", "thm");
      expect([...useProofStore.getState().collapsedBranches]).toEqual(["g1"]);

      store.toggleBranchCollapse("g1");
      store.syncFromWorker(branchingTree(), "s1");
      expect(useProofStore.getState().collapsedBranches.size).toBe(0);
    });
  });

  it("keeps the finished proof in view", () => {
    const store = useProofStore.getState();
    store.syncFromWorker(simpleTree(), "s1", "thm");
    store.syncFromWorker(simpleTree({ complete: true }), "s1");
    expect(useProofStore.getState().collapsedBranches.size).toBe(0);
  });

  it("no longer counts as proved once an applied tactic is deleted", () => {
    const store = useProofStore.getState();
    store.syncFromWorker(simpleTree({ complete: true }), "s1", "thm");
    store.onNodesChange([{ type: "remove", id: "tactic-completing-g0" }]);
    expect(useProofStore.getState()).toMatchObject({ isComplete: false, proofTreeData: null });
  });

  it("lets a lemma connect only to a goal or to a tactic that takes an expression", () => {
    const store = useProofStore.getState();
    const lemma = store.addLemmaNode({ kind: "lemma", name: "l", type: "Nat", source: "proven" }, { x: 0, y: 0 });
    const tactic = (tacticType: "apply" | "elimNat") =>
      store.addTacticNode(
        { kind: "tactic", tacticType, displayName: tacticType, parameters: {}, status: "incomplete" },
        { x: 0, y: 0 },
      );
    const canConnect = (target: string) =>
      isValidConnection(
        { source: lemma, target, sourceHandle: "lemma-output", targetHandle: "context-input" },
        useProofStore.getState().nodes,
      );
    expect(canConnect(tactic("apply"))).toBe(true);
    expect(canConnect(tactic("elimNat"))).toBe(false);
  });
});
