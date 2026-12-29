import dagre from "@dagrejs/dagre";
import type {
  ProofNode,
  ProofEdge,
  GoalNode,
  TacticNode,
  GoalNodeData,
  TacticParameters,
  ContextEntry,
} from "../store/types";
import type {
  ProofTree,
  GoalNode as ProtoGoalNode,
  ContextEntry as ProtoContextEntry,
} from "@pie/protocol";
import { nanoid } from "nanoid";

// Node size estimates (dagre needs dimensions upfront)
const GOAL_WIDTH = 220;
const GOAL_HEIGHT = 130;
const GOAL_CHARS_PER_LINE = 24;

/**
 * The height a goal node will render at, near enough for the layout to keep
 * nodes apart: a row per hypothesis and a line per stretch of the goal type.
 */
function estimateGoalHeight(goal: ProtoGoalNode["goal"]): number {
  const hypotheses = goal.context.filter((entry) => entry.introducedBy).length;
  const typeLines = Math.max(1, Math.ceil(goal.type.length / GOAL_CHARS_PER_LINE));
  return 70 + (hypotheses > 0 ? 14 + hypotheses * 22 : 0) + typeLines * 20;
}
const TACTIC_WIDTH = 160;
const TACTIC_HEIGHT = 52;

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

  // Calculate positions using tree layout
  const positions = calculateTreeLayout(proofTree.root);

  // Traverse the tree and create nodes/edges
  traverseTree(
    proofTree.root,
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
 * Calculate positions for all nodes in the tree using dagre.
 * Returns a map from node ID to the node's top-centre point.
 */
function calculateTreeLayout(
  root: ProtoGoalNode,
): Map<string, { x: number; y: number }> {
  const g = new dagre.graphlib.Graph();
  g.setDefaultEdgeLabel(() => ({}));
  g.setGraph({ rankdir: "TB", ranksep: 60, nodesep: 40, edgesep: 10 });

  // Collect all nodes and edges from the tree
  function collectNodes(node: ProtoGoalNode) {
    g.setNode(node.goal.id, { width: GOAL_WIDTH, height: estimateGoalHeight(node.goal) });

    if (node.appliedTactic && node.children.length > 0) {
      const tacticId = `tactic-for-${node.goal.id}`;
      g.setNode(tacticId, { width: TACTIC_WIDTH, height: TACTIC_HEIGHT });
      g.setEdge(node.goal.id, tacticId);
      for (const child of node.children) {
        g.setEdge(tacticId, child.goal.id);
        collectNodes(child);
      }
    } else if (node.completedBy && node.children.length === 0) {
      const tacticId = `tactic-completing-${node.goal.id}`;
      g.setNode(tacticId, { width: TACTIC_WIDTH, height: TACTIC_HEIGHT });
      g.setEdge(node.goal.id, tacticId);
    } else {
      for (const child of node.children) {
        g.setEdge(node.goal.id, child.goal.id);
        collectNodes(child);
      }
    }
  }

  collectNodes(root);
  dagre.layout(g);

  // Nodes are anchored at their top centre (the canvas sets nodeOrigin), so a node whose
  // rendered width differs from the estimate still lines up with its parent.
  const positions = new Map<string, { x: number; y: number }>();
  g.nodes().forEach((id) => {
    const n = g.node(id);
    if (n) {
      positions.set(id, { x: n.x, y: n.y - n.height / 2 });
    }
  });

  return positions;
}

/**
 * Traverse the tree and create React Flow nodes and edges
 */
function traverseTree(
  node: ProtoGoalNode,
  nodes: ProofNode[],
  edges: ProofEdge[],
  positions: Map<string, { x: number; y: number }>,
  currentGoalId: string | null,
  depth: number = 0,
  parentContextNames: Set<string> = new Set(),
): void {
  const position = positions.get(node.goal.id) || { x: 0, y: 0 };

  // Determine goal status
  let status: GoalNodeData["status"] = "pending";
  if (node.completedBy?.tacticType === "todo") {
    status = "todo";
  } else if (node.appliedTactic?.tacticType === "todo") {
    status = "todo";
  } else if (node.goal.isComplete) {
    status = "completed";
  } else if (node.goal.id === currentGoalId) {
    status = "in-progress";
  }

  // Convert context entries with scope depth, marking new entries
  const rawContext = node.goal.context || [];
  const context: ContextEntry[] = rawContext.map((entry) => ({
    ...convertContextEntry(entry),
    scopeDepth: depth,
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
      depth,
    },
  };
  nodes.push(goalNode);

  // If there's an applied tactic, create tactic node and edges
  if (node.appliedTactic && node.children.length > 0) {
    const tacticId = `tactic-for-${node.goal.id}`;
    const tacticPosition = positions.get(tacticId) || {
      x: position.x,
      y: position.y + GOAL_HEIGHT + 40,
    };

    const tacticNode: TacticNode = {
      id: tacticId,
      type: "tactic",
      position: tacticPosition,
        data: {
        kind: "tactic",
        tacticType: node.appliedTactic.tacticType,
        displayName: node.appliedTactic.displayString,
        parameters: node.appliedTactic.params as TacticParameters,
        status: "applied",
        connectedGoalId: node.goal.id,
      },
    };
    nodes.push(tacticNode);

    // Edge from goal to tactic
    edges.push({
      id: `edge-${nanoid(8)}`,
      source: node.goal.id,
      target: tacticId,
      data: { kind: "goal-to-tactic" },
    });

    // Edges from tactic to children
    node.children.forEach((child, index) => {
      edges.push({
        id: `edge-${nanoid(8)}`,
        source: tacticId,
        target: child.goal.id,
        data: { kind: "tactic-to-goal", outputIndex: index },
      });
    });
  }

  // Handle completed leaf nodes (completedBy tactic but no children)
  if (node.completedBy && node.children.length === 0) {
    const tacticId = `tactic-completing-${node.goal.id}`;
    const tacticPosition = positions.get(tacticId) || {
      x: position.x,
      y: position.y + GOAL_HEIGHT + 40,
    };

    const tacticNode: TacticNode = {
      id: tacticId,
      type: "tactic",
      position: tacticPosition,
        data: {
        kind: "tactic",
        tacticType: node.completedBy.tacticType,
        displayName: node.completedBy.displayString,
        parameters: node.completedBy.params as TacticParameters,
        status: "applied",
        connectedGoalId: node.goal.id,
      },
    };
    nodes.push(tacticNode);

    edges.push({
      id: `edge-${nanoid(8)}`,
      source: node.goal.id,
      target: tacticId,
      data: { kind: "goal-to-tactic" },
    });
  }

  // Recursively process children, passing current context for isNew detection
  for (const child of node.children) {
    traverseTree(child, nodes, edges, positions, currentGoalId, depth + 1, currentContextNames);
  }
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

