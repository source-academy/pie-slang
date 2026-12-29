import { describe, it, expect } from "vitest";
import {
  convertProofTreeToReactFlow,
  estimateGoalHeight,
  goalWidth,
  TACTIC_HEIGHT,
  tacticWidth,
} from "../convert-proof-tree";
import type { GoalNode, TacticNode } from "../../store/types";
import type { ProofTree, GoalNode as ProtoGoalNode, AppliedTactic } from "@pie/protocol";

function makeGoal(id: string, isComplete = false, isCurrent = false): ProtoGoalNode["goal"] {
  return { id, type: `(-> Nat Nat)`, context: [], isComplete, isCurrent };
}

function appliedTactic(type: string, display: string): AppliedTactic {
  return { tacticType: type as AppliedTactic["tacticType"], params: {}, displayString: display };
}

describe("convertProofTreeToReactFlow", () => {
  it("converts a single-goal tree to one GoalNode and no edges", () => {
    const tree: ProofTree = {
      root: { goal: makeGoal("g0"), children: [] },
      isComplete: false,
      currentGoalId: "g0",
    };

    const { nodes, edges } = convertProofTreeToReactFlow(tree);

    expect(nodes).toHaveLength(1);
    expect(nodes[0].type).toBe("goal");
    expect(nodes[0].id).toBe("g0");
    expect(edges).toHaveLength(0);
  });

  it("creates a TacticNode and edges for a goal with completedBy", () => {
    const tree: ProofTree = {
      root: {
        goal: makeGoal("g0", true),
        children: [],
        completedBy: appliedTactic("exact", "exact zero"),
      },
      isComplete: true,
      currentGoalId: null,
    };

    const { nodes, edges } = convertProofTreeToReactFlow(tree);

    // GoalNode + completing TacticNode
    expect(nodes).toHaveLength(2);
    const tacticNode = nodes.find((n) => n.type === "tactic");
    expect(tacticNode).toBeDefined();
    expect(tacticNode!.data.tacticType).toBe("exact");
    expect(tacticNode!.data.displayName).toBe("exact zero");

    // Edge from goal to tactic
    expect(edges).toHaveLength(1);
    expect(edges[0].source).toBe("g0");
    expect(edges[0].target).toBe(tacticNode!.id);
  });

  it("creates correct topology for a goal with children", () => {
    const tree: ProofTree = {
      root: {
        goal: makeGoal("g0"),
        children: [
          { goal: makeGoal("g1"), children: [] },
          { goal: makeGoal("g2"), children: [] },
        ],
        appliedTactic: appliedTactic("elimNat", "elim-Nat n"),
      },
      isComplete: false,
      currentGoalId: "g1",
    };

    const { nodes, edges } = convertProofTreeToReactFlow(tree);

    // g0 (goal) + tactic-for-g0 (tactic) + g1 (goal) + g2 (goal)
    const goalNodes = nodes.filter((n) => n.type === "goal");
    const tacticNodes = nodes.filter((n) => n.type === "tactic");
    expect(goalNodes).toHaveLength(3);
    expect(tacticNodes).toHaveLength(1);

    // Edges: g0->tactic, tactic->g1, tactic->g2
    expect(edges).toHaveLength(3);
    const goalToTactic = edges.find((e) => e.source === "g0");
    expect(goalToTactic).toBeDefined();
    const tacticToGoals = edges.filter((e) => e.source === tacticNodes[0].id);
    expect(tacticToGoals).toHaveLength(2);
  });

  it("infers correct status values", () => {
    const tree: ProofTree = {
      root: {
        goal: makeGoal("g0", false),
        children: [
          {
            goal: makeGoal("g1", true),
            children: [],
            completedBy: appliedTactic("exact", "exact zero"),
          },
          {
            goal: makeGoal("g2", false),
            children: [],
          },
          {
            goal: makeGoal("g3", false),
            children: [],
            completedBy: { tacticType: "exact", params: { expression: "TODO" }, displayString: "exact TODO" },
          },
        ],
        appliedTactic: appliedTactic("elimNat", "elim-Nat n"),
      },
      isComplete: false,
      currentGoalId: "g2",
    };

    const { nodes } = convertProofTreeToReactFlow(tree);

    const g1 = nodes.find((n) => n.id === "g1");
    const g2 = nodes.find((n) => n.id === "g2");
    const g3 = nodes.find((n) => n.id === "g3");

    expect(nodes.find((n) => n.id === "g0")!.data).toMatchObject({ status: "refined", stepCount: 3 });
    expect(g1!.data.status).toBe("completed");
    expect(g2!.data.status).toBe("in-progress");
    expect(g3!.data.status).toBe("todo");
  });

  it("does not call a goal proved while a hole stands below it", () => {
    const hole: ProtoGoalNode = {
      goal: makeGoal("g1", true),
      children: [],
      completedBy: { tacticType: "exact", params: { expression: "TODO" }, displayString: "exact TODO" },
    };
    const root = { goal: makeGoal("g0", true), children: [hole], appliedTactic: appliedTactic("intro", "intro n") };
    const { nodes } = convertProofTreeToReactFlow({ root, isComplete: true, currentGoalId: null });
    expect(nodes.find((n) => n.id === "g0")!.data.status).toBe("refined");
  });

  it("hides the claim under proof but keeps other definitions", () => {
    const root: ProtoGoalNode = { goal: makeGoal("g0"), children: [] };
    root.goal.context = [
      { name: "+", type: "(-> Nat Nat Nat)" },
      { name: "thm", type: "(-> Nat Nat)" },
      { name: "n", type: "Nat", introducedBy: "intro n" },
    ];
    const { nodes } = convertProofTreeToReactFlow({ root, isComplete: false, currentGoalId: "g0" }, "thm");

    const context = (nodes[0] as GoalNode).data.context;
    expect(context.map((entry) => entry.name)).toEqual(["+", "n"]);
    expect(context.map((entry) => entry.origin === "definition")).toEqual([true, false]);
  });
});

describe("hypotheses", () => {
  it("keeps a hypothesis one in the goals below the one that introduced it", () => {
    const plus = { name: "+", type: "(-> Nat Nat Nat)" };
    const [root, first, second] = [makeGoal("g0"), makeGoal("g1"), makeGoal("g2")];
    root.context = [plus];
    first.context = [plus, { name: "n", type: "Nat", introducedBy: "intro n" }];
    second.context = [plus, { name: "n", type: "Nat" }, { name: "m", type: "Nat", introducedBy: "intro m" }];
    const tree: ProofTree = {
      root: {
        goal: root,
        appliedTactic: appliedTactic("intro", "intro n"),
        children: [{
          goal: first,
          appliedTactic: appliedTactic("intro", "intro m"),
          children: [{ goal: second, children: [] }],
        }],
      },
      isComplete: false,
      currentGoalId: "g2",
    };

    const goal = convertProofTreeToReactFlow(tree).nodes.find((n): n is GoalNode => n.id === "g2")!;

    expect(goal.data.context.map((e) => [e.name, e.origin, e.isNew])).toEqual([
      ["+", "definition", false],
      ["n", "free", false],
      ["m", "free", true],
    ]);
  });
});

describe("layout", () => {
  const leaf = (id: string, tactic?: string): ProtoGoalNode => ({
    goal: makeGoal(id, !!tactic),
    children: [],
    completedBy: tactic ? appliedTactic("exact", tactic) : undefined,
  });
  const branch = (id: string, ...children: ProtoGoalNode[]): ProtoGoalNode => ({
    goal: makeGoal(id),
    children,
    appliedTactic: appliedTactic("elimNat", "elim-Nat n"),
  });

  const siblings = branch("g0", leaf("g1"), leaf("g2"), leaf("g3"));
  const uneven = branch(
    "g0",
    leaf("g1", "exact 0"),
    branch("g2", branch("g3", branch("g4", leaf("g5"), leaf("g6")), leaf("g7", "exact 1"))),
  );
  const tall = branch("g0", leaf("g1", "exact 0"), leaf("g2"));
  tall.children[0].goal.type = "(= Nat n m) ".repeat(20);
  tall.children[0].goal.context = ["a", "b", "c"].map((name) => ({ name, type: "Nat", introducedBy: "intro" }));

  const wide = branch("g0", branch("g1", leaf("g2", "exact 0"), leaf("g3")), leaf("g4"));
  wide.children[0].children[0].goal.type = "(= Nat (+ n (+ m k)) (+ (+ n m) k))";
  wide.children[0].children[0].completedBy = appliedTactic("exact", "exact (cong (associativity n m k) (+ 1))");

  function layout(root: ProtoGoalNode) {
    const goals = new Map<string, ProtoGoalNode["goal"]>();
    (function collect(node: ProtoGoalNode) {
      goals.set(node.goal.id, node.goal);
      node.children.forEach(collect);
    })(root);

    const { nodes, edges } = convertProofTreeToReactFlow({ root, isComplete: false, currentGoalId: null });
    // A position is the top centre of its node.
    const boxes = nodes.map(({ id, type, position, data }) => {
      const width = type === "goal"
        ? goalWidth(goals.get(id)!)
        : tacticWidth(appliedTactic("exact", (data as TacticNode["data"]).displayName));
      const height = type === "goal" ? estimateGoalHeight(goals.get(id)!) : TACTIC_HEIGHT;
      return { id, centre: position.x, left: position.x - width / 2, right: position.x + width / 2, top: position.y, bottom: position.y + height };
    });
    return { boxes, edges };
  }

  it.each([["siblings", siblings], ["an uneven tree", uneven], ["a tall goal", tall], ["wide goals", wide]])(
    "keeps the nodes of %s apart", (_name, root) => {
      const { boxes } = layout(root);
      for (const a of boxes) {
        for (const b of boxes) {
          if (a.id >= b.id) continue;
          const overlap = a.left < b.right && b.left < a.right && a.top < b.bottom && b.top < a.bottom;
          expect(overlap, `${a.id} overlaps ${b.id}`).toBe(false);
        }
      }
    });

  it.each([["siblings", siblings], ["an uneven tree", uneven], ["wide goals", wide]])(
    "draws the subgoals of %s from left to right in order", (_name, root) => {
      const { boxes } = layout(root);
      const left = (node: ProtoGoalNode) => boxes.find((box) => box.id === node.goal.id)!.left;
      (function check(node: ProtoGoalNode) {
        const lefts = node.children.map(left);
        expect(lefts).toEqual([...lefts].sort((a, b) => a - b));
        node.children.forEach(check);
      })(root);
    });

  it.each([["siblings", siblings], ["an uneven tree", uneven]])(
    "centres each tactic of %s under its goal", (_name, root) => {
      const { boxes, edges } = layout(root);
      const centre = (id: string) => boxes.find((box) => box.id === id)!.centre;
      for (const edge of edges.filter((e) => e.data?.kind === "goal-to-tactic")) {
        expect(centre(edge.target)).toBeCloseTo(centre(edge.source));
      }
    });
});
