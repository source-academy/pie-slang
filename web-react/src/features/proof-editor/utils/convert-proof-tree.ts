import type {
  ProofNode,
  ProofEdge,
  GoalNode,
  TacticNode,
  GoalNodeData,
  ContextEntry,
} from "../store/types";
import type {
  AppliedTactic,
  ProofTree,
  GoalNode as ProtoGoalNode,
  ContextEntry as ProtoContextEntry,
} from "@pie/protocol";
import { nanoid } from "nanoid";

// Sizes of the text on the canvas, set in globals.css (.pe-goal and .pe-tactic).
const CHAR_WIDTH = 7.3;
const LINE_HEIGHT = 18;
const GOAL_PADDING = 48;

const SIBLING_GAP = 32;
// Room for a stepped edge to turn between two levels.
const LEVEL_GAP = 52;
export const TACTIC_HEIGHT = 34;

function clamp(value: number, min: number, max: number): number {
  return Math.min(max, Math.max(min, Math.ceil(value)));
}

/** The width a goal node is given: its longest line, within limits. */
export function goalWidth(goal: ProtoGoalNode["goal"]): number {
  const hypotheses = goal.context
    .filter((entry) => entry.introducedBy)
    .map((entry) => entry.name.length + entry.type.length + 3);
  return clamp(Math.max(goal.type.length, ...hypotheses) * CHAR_WIDTH + GOAL_PADDING, 200, 320);
}

/**
 * The height a goal node will render at, near enough for the layout to keep
 * nodes apart: a row per hypothesis and a line per stretch of the goal type.
 */
export function estimateGoalHeight(goal: ProtoGoalNode["goal"]): number {
  const charsPerLine = Math.floor((goalWidth(goal) - GOAL_PADDING) / CHAR_WIDTH);
  const hypotheses = goal.context.filter((entry) => entry.introducedBy).length;
  const typeLines = Math.max(1, Math.ceil(goal.type.length / charsPerLine));
  return 56 + (hypotheses > 0 ? 13 + hypotheses * 22 : 0) + typeLines * LINE_HEIGHT;
}

/** The most room a tactic node takes; a longer name is cut off. */
export function tacticWidth(tactic: AppliedTactic): number {
  return clamp(tactic.displayString.length * CHAR_WIDTH + 28, 80, 260);
}

/**
 * The tree with each hypothesis marked in every goal below the one that introduced it. The
 * interpreter marks it only there, so further down it would look like a definition of the source.
 */
function withInheritedHypotheses(
  node: ProtoGoalNode,
  inherited: Map<string, string> = new Map(),
): ProtoGoalNode {
  const introducedBy = new Map(inherited);
  const context = node.goal.context.map((entry) => {
    const tactic = entry.introducedBy ?? inherited.get(entry.name);
    if (tactic) introducedBy.set(entry.name, tactic);
    return { ...entry, introducedBy: tactic };
  });
  return {
    ...node,
    goal: { ...node.goal, context },
    children: node.children.map((child) => withInheritedHypotheses(child, introducedBy)),
  };
}

interface ConversionResult {
  nodes: ProofNode[];
  edges: ProofEdge[];
}

/**
 * Convert a ProofTree from the protocol to React Flow nodes and edges.
 *
 * This function traverses the proof tree and creates:
 * - GoalNode for each goal
 * - TacticNode for each applied tactic
 * - Edges connecting goals to tactics and tactics to subgoals
 */
export function convertProofTreeToReactFlow(
  proofTree: ProofTree,
  claimName?: string,
): ConversionResult {
  const nodes: ProofNode[] = [];
  const edges: ProofEdge[] = [];

  const root = withInheritedHypotheses(proofTree.root);

  // Calculate positions using tree layout
  const positions = calculateTreeLayout(root);

  // Traverse the tree and create nodes/edges
  traverseTree(
    root,
    nodes,
    edges,
    positions,
    proofTree.currentGoalId,
  );

  // The claim under proof is in every goal's context, but a proof cannot use
  // the claim it is proving.
  if (claimName) {
    for (const node of nodes) {
      if (node.type !== "goal") continue;
      node.data.context = node.data.context.filter(
        (entry) => !(entry.origin === "definition" && entry.name === claimName),
      );
    }
  }

  return { nodes, edges };
}

/**
 * Places the tree top-down: subgoals from left to right in the order of the
 * script, each goal centred above its subtree. Returns a map from node ID to
 * the node's top-centre point; the canvas sets nodeOrigin to match.
 */
function calculateTreeLayout(
  root: ProtoGoalNode,
): Map<string, { x: number; y: number }> {
  const positions = new Map<string, { x: number; y: number }>();
  const subtreeWidths = new Map<ProtoGoalNode, number>();

  const rowWidth = (children: ProtoGoalNode[]) =>
    children.reduce((sum, child) => sum + subtreeWidths.get(child)!, 0) +
    SIBLING_GAP * Math.max(0, children.length - 1);

  function measure(node: ProtoGoalNode) {
    node.children.forEach(measure);
    const tactic = node.appliedTactic ?? node.completedBy;
    subtreeWidths.set(
      node,
      Math.max(goalWidth(node.goal), tactic ? tacticWidth(tactic) : 0, rowWidth(node.children)),
    );
  }

  function place(node: ProtoGoalNode, left: number, top: number) {
    const x = left + subtreeWidths.get(node)! / 2;
    positions.set(node.goal.id, { x, y: top });

    let y = top + estimateGoalHeight(node.goal) + LEVEL_GAP;
    const tacticId = tacticNodeId(node);
    if (tacticId) {
      positions.set(tacticId, { x, y });
      y += TACTIC_HEIGHT + LEVEL_GAP;
    }

    let childLeft = x - rowWidth(node.children) / 2;
    for (const child of node.children) {
      place(child, childLeft, y);
      childLeft += subtreeWidths.get(child)! + SIBLING_GAP;
    }
  }

  measure(root);
  place(root, 0, 0);
  return positions;
}

/** The node of the tactic applied to a goal, if there is one. */
function tacticNodeId(node: ProtoGoalNode): string | null {
  if (node.children.length > 0) return node.appliedTactic ? `tactic-for-${node.goal.id}` : null;
  return node.completedBy ? `tactic-completing-${node.goal.id}` : null;
}

/** Whether a hole stands in for the proof. The checker accepts it, but the goal is not proved. */
function isTodo(node: ProtoGoalNode): boolean {
  return /^TODO(-|$)/.test(node.completedBy?.params.expression?.trim() ?? "");
}

function hasTodo(node: ProtoGoalNode): boolean {
  return isTodo(node) || node.children.some(hasTodo);
}

/**
 * Traverse the tree and create React Flow nodes and edges.
 * Returns the number of tactics applied in it.
 */
function traverseTree(
  node: ProtoGoalNode,
  nodes: ProofNode[],
  edges: ProofEdge[],
  positions: Map<string, { x: number; y: number }>,
  currentGoalId: string | null,
  parentContextNames: Set<string> = new Set(),
): number {
  const position = positions.get(node.goal.id)!;

  let status: GoalNodeData["status"] = "pending";
  if (isTodo(node)) {
    status = "todo";
  } else if (node.goal.isComplete && !hasTodo(node)) {
    status = "completed";
  } else if (node.appliedTactic && node.children.length > 0) {
    status = "refined";
  } else if (node.goal.id === currentGoalId) {
    status = "in-progress";
  }

  // Mark the entries this goal introduced
  const rawContext = node.goal.context || [];
  const context: ContextEntry[] = rawContext.map((entry) => ({
    ...convertContextEntry(entry),
    isNew: !parentContextNames.has(entry.name),
  }));

  // Build current context names set for children
  const currentContextNames = new Set(rawContext.map((e) => e.name));

  // Create goal node
  const goalNode: GoalNode = {
    id: node.goal.id,
    type: "goal",
    position,
    data: {
      kind: "goal",
      goalType: node.goal.type,
      expandedGoalType: node.goal.expandedType, // Full expanded type (if different)
      context,
      status,
      parentGoalId: undefined,
      completedBy: node.completedBy?.displayString,
      isSubtreeComplete: node.isSubtreeComplete,
      width: goalWidth(node.goal),
    },
  };
  nodes.push(goalNode);

  let stepCount = 0;
  const tactic = node.children.length > 0 ? node.appliedTactic : node.completedBy;
  const tacticId = tacticNodeId(node);
  if (tactic && tacticId) {
    stepCount = 1;
    const tacticNode: TacticNode = {
      id: tacticId,
      type: "tactic",
      position: positions.get(tacticId)!,
      data: {
        kind: "tactic",
        tacticType: tactic.tacticType,
        displayName: tactic.displayString,
        parameters: { ...tactic.params },
        status: "applied",
        connectedGoalId: node.goal.id,
      },
    };
    nodes.push(tacticNode);

    edges.push({
      id: `edge-${nanoid(8)}`,
      source: node.goal.id,
      target: tacticId,
      // Without a handle, React Flow takes the first, which belongs to a hypothesis.
      sourceHandle: "goal-output",
      targetHandle: "goal-input",
      data: { kind: "goal-to-tactic" },
    });

    node.children.forEach((child, index) => {
      edges.push({
        id: `edge-${nanoid(8)}`,
        source: tacticId,
        target: child.goal.id,
        sourceHandle: "tactic-output",
        targetHandle: "goal-input",
        data: { kind: "tactic-to-goal", outputIndex: index },
      });
    });
  }

  for (const child of node.children) {
    stepCount += traverseTree(child, nodes, edges, positions, currentGoalId, currentContextNames);
  }
  goalNode.data.stepCount = stepCount;
  return stepCount;
}

/**
 * Convert a serializable context entry to internal format
 */
function classifyContextOrigin(entry: ProtoContextEntry): ContextEntry["origin"] {
  if (!entry.introducedBy) {
    // No tactic introduced it — it's a global definition or pre-existing context
    return "definition";
  }

  // Check if introduced by an elimination tactic (inductive hypothesis)
  const elimTactics = ["elimNat", "elimList", "elimVec", "elimEither", "elimEqual", "elimAbsurd",
                       "elim-Nat", "elim-List", "elim-Vec", "elim-Either", "elim-Equal", "elim-Absurd",
                       "induction"];
  const introducedByLower = entry.introducedBy.toLowerCase();
  for (const et of elimTactics) {
    if (introducedByLower.includes(et.toLowerCase())) {
      return "inductive-hypothesis";
    }
  }

  // Heuristic: if variable name is commonly used for inductive hypotheses,
  // or its type is an equality type (= ...), classify as inductive-hypothesis.
  // This handles cases where `ih` is introduced by `intro` after `elimNat`
  // creates a Π-type step goal.
  const nameLC = entry.name.toLowerCase();
  const isIHName = nameLC === "ih" || nameLC.startsWith("ih-") || nameLC.startsWith("ih_");
  const isEqualityType = entry.type.startsWith("(=") || entry.type.startsWith("(= ");
  if (isIHName || (isEqualityType && entry.introducedBy === "intro")) {
    return "inductive-hypothesis";
  }

  // Introduced by intro or other tactic → free variable
  return "free";
}

function convertContextEntry(entry: ProtoContextEntry): ContextEntry {
  return {
    id: `ctx-${entry.name}`,
    name: entry.name,
    type: entry.type,
    origin: classifyContextOrigin(entry),
    introducedBy: entry.introducedBy,
  };
}

