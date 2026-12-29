import type {
  Node,
  Edge,
  NodeChange,
  EdgeChange,
  Connection,
} from "@xyflow/react";
import type {
  TacticType,
  TacticParams,
  ContextEntry as ProtoContextEntry,
  ProofTree,
  GlobalEntry,
} from "@pie/protocol";

// Re-export protocol types used widely across the frontend
export type { TacticType };

// ============================================
// Context & Scope Types
// UI extends protocol ContextEntry with display-layer fields
// ============================================

export interface ContextEntry extends ProtoContextEntry {
  id: string;
  origin: "definition" | "free" | "inductive-hypothesis" | "inherited" | "introduced";
  scopeDepth?: number; // 0 = top-level, increments per nested goal
  isNew?: boolean; // true if this entry was introduced at THIS goal (not inherited from parent)
}

// ============================================
// Tactic Types
// UI extends protocol TacticParams with frontend-specific fields
// ============================================

export interface TacticParameters extends TacticParams {
  targetContextId?: string; // For elim tactics (UI: which context block was connected)
  [key: string]: unknown; // Index signature for React Flow compatibility
}

// ============================================
// Node Data Types
// React Flow v12 requires data to be compatible with Record<string, unknown>
// ============================================

export interface GoalNodeData {
  kind: "goal";
  goalType: string; // The type to prove
  expandedGoalType?: string; // Optinal expanded type
  context: ContextEntry[]; // Scoped context for this goal
  status: "pending" | "in-progress" | "completed" | "todo";
  parentGoalId?: string; // For scope inheritance
  completedBy?: string; // Tactic that solved this goal
  isSubtreeComplete?: boolean; // For collapse eligibility
  depth?: number; // Scope depth in the proof tree (0 = root, increments per tactic)
  lastTacticError?: ErrorDetail; // Most recent tactic error on this goal
  lastFailedTactic?: string; // Which tactic produced the error (e.g., "exact (same n)")
  [key: string]: unknown; // Index signature for React Flow compatibility
}

/**
 * Tactic node status:
 * - 'incomplete': Tactic is on canvas but missing required parameters
 * - 'ready': All parameters provided, ready to apply (but not yet connected/applied)
 * - 'applied': Successfully applied to a goal, child goals created
 * - 'error': Tactic application failed (type error, invalid goal, etc.)
 */
export type TacticNodeStatus = "incomplete" | "ready" | "applied" | "error";

import type { ErrorDetail } from "@pie/protocol";
export type { ErrorDetail };

export interface TacticNodeData {
  kind: "tactic";
  tacticType: TacticType;
  displayName: string;
  parameters: TacticParameters;
  status: TacticNodeStatus;
  connectedGoalId?: string; // Which goal this tactic is connected to
  errorMessage?: string; // Error message when status is 'error'
  errorDetail?: ErrorDetail; // Structured error info for richer display
  [key: string]: unknown; // Index signature for React Flow compatibility
}

export interface LemmaNodeData {
  kind: "lemma";
  name: string;
  type: string;
  source: "definition" | "claim" | "proven";
  [key: string]: unknown; // Index signature for React Flow compatibility
}

// ============================================
// React Flow Node Union Types
// ============================================

export type GoalNode = Node<GoalNodeData, "goal">;
export type TacticNode = Node<TacticNodeData, "tactic">;
export type LemmaNode = Node<LemmaNodeData, "lemma">;

export type ProofNode = GoalNode | TacticNode | LemmaNode;

// ============================================
// Edge Types
// ============================================

export interface ProofEdgeData {
  kind:
  | "goal-to-tactic"
  | "tactic-to-goal"
  | "lemma-to-tactic"
  | "context-to-tactic"
  | "goal-to-lemma"
  | "lemma-to-goal";
  outputIndex?: number; // Which output port of tactic
  contextVarId?: string; // Which context variable (for context-to-tactic edges)
  [key: string]: unknown; // Index signature for React Flow compatibility
}

export type ProofEdge = Edge<ProofEdgeData>;

// ============================================
// Proof Store Types
// ============================================

export interface ProofState {
  // React Flow state
  nodes: ProofNode[];
  edges: ProofEdge[];

  isComplete: boolean;

  // Session tracking (for worker sync)
  sessionId: string | null;

  // Proof tree data for script generation
  proofTreeData: ProofTree | null;
  claimName: string | null;

  // Position preservation
  manualPositions: Map<string, { x: number; y: number }>;

  // Branch collapse state
  collapsedBranches: Set<string>;  // Set of goal IDs whose subtrees are collapsed
}

export interface ProofActions {
  // Node operations
  addGoalNode: (
    goal: GoalNodeData,
    position: { x: number; y: number },
  ) => string;
  addTacticNode: (
    tactic: TacticNodeData,
    position: { x: number; y: number },
  ) => string;
  addLemmaNode: (
    lemma: LemmaNodeData,
    position: { x: number; y: number },
  ) => string;
  updateNode: <T extends ProofNode>(
    id: string,
    data: Partial<T["data"]>,
  ) => void;

  // Edge operations
  connectNodes: (
    sourceId: string,
    targetId: string,
    data: ProofEdgeData,
  ) => void;

  // Sync from worker
  syncFromWorker: (
    proofTree: ProofTree,
    sessionId: string,
    claimName?: string,
    theorems?: GlobalEntry[],
  ) => void;

  // Retrieve current worker proof tree data for script export
  getProofTreeForWorker: () => ProofTree | null;

  // Proof state
  reset: () => void;

  // React Flow handlers
  onNodesChange: (changes: NodeChange<ProofNode>[]) => void;
  onEdgesChange: (changes: EdgeChange<ProofEdge>[]) => void;
  onConnect: (connection: Connection) => void;

  // Position management
  setManualPosition: (nodeId: string, position: { x: number; y: number }) => void;
  clearManualPositions: () => void;

  // Branch collapse management
  toggleBranchCollapse: (goalId: string) => void;
  expandAllBranches: () => void;
}

export type ProofStore = ProofState & ProofActions;
