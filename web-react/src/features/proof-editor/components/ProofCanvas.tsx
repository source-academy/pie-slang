import { useCallback, useRef, useMemo, useEffect, useState } from "react";
import {
  ReactFlow,
  Background,
  MiniMap,
  Panel,
  useReactFlow,
  type NodeMouseHandler,
  type NodeChange,
  type Connection,
  type Node,
} from "@xyflow/react";
import "@xyflow/react/dist/style.css";

import { useProofStore, useUIStore, isValidConnection, useClearManualPositions, useHasManualPositions, useCollapsedBranches, useHasCollapsedBranches, useExpandAllBranches } from "../store";
import { nodeTypes } from "./nodes";
import { setRequestHintCallback } from "./nodes/GoalNode";
import { edgeTypes, getEdgeStyle } from "./edges";
import type {
  ProofNode,
  GoalNode,
  TacticNode,
  LemmaNode,
  TacticNodeData,
} from "../store/types";
import type { TacticType } from "@pie/protocol";
import { TACTIC_REQUIREMENTS } from "@pie/protocol";
import type { GhostTacticNodeData } from "./nodes/GhostTacticNode";
import { useDemoData } from "../hooks/useDemoData";
import { useHintSystem } from "../hooks/useHintSystem";
import { useHintStore } from "../store/hint-store";
import { TACTICS } from "../data/tactics";
import { applyTactic as triggerApplyTactic } from "../utils/tactic-callback";
import { extractParameters } from "./nodes/LemmaNode";

/**
 * Builds the compound expression string for a lemma node by inspecting
 * incoming context-to-lemma edges.
 */
function buildLemmaExpression(
  lemmaNode: LemmaNode,
  edges: import("../store/types").ProofEdge[],
  nodes: import("../store/types").ProofNode[]
): string {
  const parameters = extractParameters(lemmaNode.data.type);
  if (parameters.length === 0) {
    return lemmaNode.data.name;
  }

  const incomingEdges = edges.filter(
    (e) => e.target === lemmaNode.id && e.data?.kind === "context-to-lemma"
  );

  const args = parameters.map((param) => {
    const edge = incomingEdges.find(
      (e) => e.targetHandle === `lemma-input-${param}`
    );
    if (edge && edge.data?.contextVarId) {
      const sourceGoal = nodes.find((n) => n.id === edge.source) as GoalNode | undefined;
      const contextVar = sourceGoal?.data.context.find(
        (c) => c.id === edge.data?.contextVarId
      );
      return contextVar ? contextVar.name : "?";
    }
    return "?";
  });

  return `(${lemmaNode.data.name} ${args.join(" ")})`;
}

/**
 * ProofCanvas Component
 *
 * The main proof visualization canvas using React Flow.
 * Renders the proof tree with custom goal, tactic, and lemma nodes.
 */
// Nodes are placed by their top centre so parents and children line up
// whatever width their content gives them.
const NODE_ORIGIN: [number, number] = [0.5, 0];

export function ProofCanvas() {
  // Initialize demo data for testing
  useDemoData();

  const reactFlowWrapper = useRef<HTMLDivElement>(null);
  const { screenToFlowPosition, zoomIn, zoomOut, fitView } = useReactFlow();

  // State for delete confirmation dialog
  const [deleteConfirmation, setDeleteConfirmation] = useState<{
    nodeId: string;
    nodeName: string;
  } | null>(null);
  const [pendingChanges, setPendingChanges] = useState<
    NodeChange<ProofNode>[] | null
  >(null);

  // Get state from stores
  const nodes = useProofStore((s) => s.nodes);
  const edges = useProofStore((s) => s.edges);
  const sessionId = useProofStore((s) => s.sessionId);
  const onNodesChange = useProofStore((s) => s.onNodesChange);
  const onEdgesChange = useProofStore((s) => s.onEdgesChange);
  const storeOnConnect = useProofStore((s) => s.onConnect);
  const addTacticNode = useProofStore((s) => s.addTacticNode);
  const addLemmaNode = useProofStore((s) => s.addLemmaNode);
  const updateNode = useProofStore((s) => s.updateNode);

  const selectNode = useUIStore((s) => s.selectNode);
  const setHoveredNode = useUIStore((s) => s.setHoveredNode);
  const clearDragState = useUIStore((s) => s.clearDragState);

  // Position management
  const clearManualPositions = useClearManualPositions();
  const hasManualPositions = useHasManualPositions();

  // Branch collapse management
  const collapsedBranches = useCollapsedBranches();
  const hasCollapsedBranches = useHasCollapsedBranches();
  const expandAllBranches = useExpandAllBranches();

  // Hint system
  const {
    requestHint,
    getMoreDetail,
    acceptGhostNode,
    dismissGhostNode,
    goalHints,
  } = useHintSystem();

  // Register hint callback for GoalNode
  // A new session replaces the tree and a tactic grows it, often past the
  // edge of the canvas, so bring the whole tree back into view. The fit waits
  // a frame for React Flow to measure the new nodes.
  const proofNodeCount = nodes.length;
  useEffect(() => {
    if (!sessionId) return;
    const frame = requestAnimationFrame(() => {
      fitView({ padding: 0.15, maxZoom: 1, duration: 200 });
    });
    return () => cancelAnimationFrame(frame);
  }, [sessionId, proofNodeCount, fitView]);

  useEffect(() => {
    console.log("[ProofCanvas] Registering hint callback");
    setRequestHintCallback(requestHint);
    return () => {
      console.log("[ProofCanvas] Unregistering hint callback");
      setRequestHintCallback(null);
    };
  }, [requestHint]);

  /**
   * Intercept node changes to warn before deleting applied tactics
   */
  const handleNodesChange = useCallback(
    (changes: NodeChange<ProofNode>[]) => {
      // Hint positions live in hint-store, not proof-store.
      const hintStore = useHintStore.getState();
      const ghosts = new Map([...hintStore.goalHints.values()]
        .filter(h => h.ghostNode)
        .map(h => [h.ghostNode!.id, h.goalId]));
      for (const change of changes) {
        if (!('id' in change) || !ghosts.has(change.id)) continue;
        if (change.type === 'position' && change.position) hintStore.moveGhostNode(change.id, change.position);
        if (change.type === 'remove') hintStore.dismissGhostNode(ghosts.get(change.id)!);
      }
      changes = changes.filter(change => !('id' in change) || !ghosts.has(change.id));
      if (changes.length === 0) return;
      // Check if any of the changes are removing an applied tactic
      const removeChanges = changes.filter((c) => c.type === "remove");

      for (const change of removeChanges) {
        if (change.type !== "remove") continue;

        const nodeToRemove = nodes.find((n) => n.id === change.id);
        if (!nodeToRemove) continue;

        // Check if it's an applied tactic
        if (nodeToRemove.type === "tactic") {
          const tacticData = nodeToRemove.data as TacticNodeData;
          if (tacticData.status === "applied") {
            // Show confirmation dialog
            setDeleteConfirmation({
              nodeId: change.id,
              nodeName: tacticData.displayName,
            });
            setPendingChanges(changes);
            return; // Don't apply changes yet
          }
        }

        // Check if it's a completed goal (also shouldn't be deleted easily)
        if (nodeToRemove.type === "goal") {
          const goalData = nodeToRemove.data;
          if (goalData.status === "completed") {
            setDeleteConfirmation({
              nodeId: change.id,
              nodeName: `Goal: ${goalData.goalType.substring(0, 30)}...`,
            });
            setPendingChanges(changes);
            return; // Don't apply changes yet
          }
        }
      }

      // No applied tactics being removed, proceed normally
      onNodesChange(changes);
    },
    [nodes, onNodesChange],
  );

  /**
   * Confirm deletion of applied tactic
   */
  const handleConfirmDelete = useCallback(() => {
    if (pendingChanges) {
      onNodesChange(pendingChanges);
    }
    setDeleteConfirmation(null);
    setPendingChanges(null);
  }, [pendingChanges, onNodesChange]);

  /**
   * Cancel deletion
   */
  const handleCancelDelete = useCallback(() => {
    setDeleteConfirmation(null);
    setPendingChanges(null);
  }, []);

  /**
   * Enhanced onConnect handler that:
   * 1. Creates the visual edge (via store)
   * 2. Detects goal↔tactic connections
   * 3. Updates tactic's connectedGoalId
   * 4. Triggers tactic application if tactic is ready
   */
  const handleConnect = useCallback(
    async (connection: Connection) => {
      // First, let the store create the edge
      storeOnConnect(connection);

      // Find source and target nodes
      const sourceNode = nodes.find((n) => n.id === connection.source);
      const targetNode = nodes.find((n) => n.id === connection.target);

      if (!sourceNode || !targetNode) return;

      // Identify goal and tactic in the connection
      let goalNode: GoalNode | undefined;
      let tacticNode: TacticNode | undefined;
      let isContextEdge = false;

      // Goal → Tactic (including context → tactic)
      if (sourceNode.type === "goal" && targetNode.type === "tactic") {
        goalNode = sourceNode as GoalNode;
        tacticNode = targetNode as TacticNode;
        isContextEdge = connection.sourceHandle?.startsWith("ctx-") ?? false;
      }
      // Tactic → Goal (reverse direction)
      else if (sourceNode.type === "tactic" && targetNode.type === "goal") {
        // Note: This is typically tactic-output → goal-input (for subgoals)
        // We don't trigger application for this direction
        return;
      }
      // Lemma → Tactic
      else if (sourceNode.type === "lemma" && targetNode.type === "tactic") {
        const lemmaNode = sourceNode as LemmaNode;
        tacticNode = targetNode as TacticNode;

        const state = useProofStore.getState();
        // Since state.edges might not yet have the new connection, add it manually
        const tempEdges = [...state.edges, {
          source: connection.source,
          target: connection.target,
          sourceHandle: connection.sourceHandle,
          targetHandle: connection.targetHandle,
          data: { kind: "lemma-to-tactic" as const }
        } as any];
        const expression = buildLemmaExpression(lemmaNode, tempEdges, state.nodes);

        const tacticType = tacticNode.data.tacticType;
        let newParams = { ...tacticNode.data.parameters };
        newParams.expression = expression;

        updateNode(tacticNode.id, {
          parameters: newParams,
          status: "ready", // assume ready
        });

        // Trigger application if it's already connected to a goal
        if (tacticNode.data.connectedGoalId && !expression.includes("?")) {
          console.log(
            "[ProofCanvas] Lemma connected, applying tactic:",
            tacticType,
          );
          await triggerApplyTactic(
            tacticNode.data.connectedGoalId,
            tacticType,
            newParams,
            tacticNode.id,
          );
        }
        return;
      }
      // Goal → Lemma (Direct Application OR Context Binding)
      else if (sourceNode.type === "goal" && targetNode.type === "lemma") {
        const lemmaNode = targetNode as LemmaNode;
        const goalNode = sourceNode as GoalNode;
        const state = useProofStore.getState();

        // 1. Smart Type Matching: if the goal perfectly matches the lemma's type,
        // we can apply it directly without needing to map individual Pi parameters.
        const isPerfectMatch = goalNode.data.goalType === lemmaNode.data.type;

        if (isPerfectMatch && !connection.sourceHandle?.startsWith("ctx-")) {
          console.log(
            "[ProofCanvas] Smart type match! Goal connected directly to lemma, applying exact:",
            lemmaNode.data.name,
          );
          await triggerApplyTactic(
            sourceNode.id,
            "exact",
            { expression: lemmaNode.data.name },
            sourceNode.id,
          );
          return;
        }

        // 2. Otherwise, proceed with normal parameter extraction.
        // The newly connected edge is from Goal to Lemma (context binding)
        const newEdgeData = {
          kind: "context-to-lemma" as const,
          contextVarId: connection.sourceHandle?.replace("ctx-", "")
        };
        const tempEdges = [...state.edges, {
          source: connection.source,
          target: connection.target,
          sourceHandle: connection.sourceHandle,
          targetHandle: connection.targetHandle,
          data: newEdgeData
        } as any];
        const expression = buildLemmaExpression(lemmaNode, tempEdges, state.nodes);

        if (!expression.includes("?")) {
          // Check if lemma goes to a goal (Direct Application) or a tactic
          // For direct application edge, check if it's the current connection or an existing one
          const isDirectApp = connection.sourceHandle === "goal-output" && connection.targetHandle === "lemma-input";
          const directAppEdge = isDirectApp ? { source: connection.source, target: connection.target } : state.edges.find(e => e.target === lemmaNode.id && e.data?.kind === "goal-to-lemma");

          const tacticEdge = state.edges.find(e => e.source === lemmaNode.id && e.data?.kind === "lemma-to-tactic");

          if (directAppEdge) {
            console.log(
              "[ProofCanvas] Goal connected directly to lemma, applying exact:",
              expression,
            );
            await triggerApplyTactic(
              directAppEdge.source,
              "exact",
              { expression },
            );
          } else if (tacticEdge) {
            const connectedTactic = state.nodes.find(n => n.id === tacticEdge.target) as TacticNode | undefined;
            if (connectedTactic && connectedTactic.data.connectedGoalId) {
              updateNode(connectedTactic.id, {
                parameters: { ...connectedTactic.data.parameters, expression }
              });
              console.log("[ProofCanvas] Context edge connected, triggering lemma's tactic:", connectedTactic.data.tacticType);
              await triggerApplyTactic(
                connectedTactic.data.connectedGoalId,
                connectedTactic.data.tacticType,
                { ...connectedTactic.data.parameters, expression },
                connectedTactic.id
              );
            }
          }
        }
        return;
      }
      // Lemma → Goal (Direct Application)
      else if (sourceNode.type === "lemma" && targetNode.type === "goal") {
        const lemmaNode = sourceNode as LemmaNode;
        const goalTargetNode = targetNode as GoalNode;

        const isPerfectMatch = goalTargetNode.data.goalType === lemmaNode.data.type;

        if (isPerfectMatch) {
          console.log(
            "[ProofCanvas] Smart type match! Lemma connected directly to goal, applying exact:",
            lemmaNode.data.name,
          );
          await triggerApplyTactic(
            goalTargetNode.id,
            "exact",
            { expression: lemmaNode.data.name },
          );
        } else {
          // If it isn't a perfect match, we could potentially try 'exact' anyway,
          // or we can just pass the expression and let the worker figure it out.
          console.log(
            "[ProofCanvas] Lemma connected to goal, but types don't match perfectly. Trying exact anyway:",
            lemmaNode.data.name,
          );
          await triggerApplyTactic(
            goalTargetNode.id,
            "exact",
            { expression: lemmaNode.data.name },
          );
        }
        return;
      }

      if (!goalNode || !tacticNode) return;

      // Handle context-to-tactic edge: update tactic's target parameter
      if (isContextEdge && connection.sourceHandle) {
        const contextVarId = connection.sourceHandle.replace("ctx-", "");
        const contextEntry = goalNode.data.context.find(
          (c) => c.id === contextVarId,
        );
        if (contextEntry) {
          updateNode(tacticNode.id, {
            parameters: {
              ...tacticNode.data.parameters,
              targetContextId: contextVarId,
              variableName: contextEntry.name,
            },
            connectedGoalId: goalNode.id,
            // Update status to 'ready' if this was the missing parameter
            status: "ready",
          });

          // Now trigger application since the tactic is ready
          console.log(
            "[ProofCanvas] Context edge connected, applying tactic:",
            tacticNode.data.tacticType,
          );
          await triggerApplyTactic(
            goalNode.id,
            tacticNode.data.tacticType,
            {
              ...tacticNode.data.parameters,
              targetContextId: contextVarId,
              variableName: contextEntry.name,
            },
            tacticNode.id, // Pass tactic node ID for error handling
          );
        }
        return;
      }

      // Handle goal-to-tactic edge: update connectedGoalId and maybe apply
      updateNode(tacticNode.id, {
        connectedGoalId: goalNode.id,
      });

      // Special handling for 'todo' tactic: update local state immediately
      if (tacticNode.data.tacticType === "todo") {
        // Mark goal as todo
        updateNode(goalNode.id, { status: "todo" });
        // Mark tactic as applied so it persists visuals
        updateNode(tacticNode.id, {
          status: "applied",
          connectedGoalId: goalNode.id,
        });

        // If no session (e.g. demo mode), don't try to call backend
        if (!sessionId) {
          console.log("[ProofCanvas] Todo tactic applied locally (no session)");
          return;
        }
      }

      // If tactic is already 'ready' (params complete), apply it
      if (
        tacticNode.data.status === "ready" ||
        tacticNode.data.tacticType === "todo"
      ) {
        console.log(
          "[ProofCanvas] Edge connected to ready tactic, applying:",
          tacticNode.data.tacticType,
        );
        await triggerApplyTactic(
          goalNode.id,
          tacticNode.data.tacticType,
          tacticNode.data.parameters,
          tacticNode.id, // Pass tactic node ID for error handling
        );
      }
    },
    [nodes, storeOnConnect, updateNode, sessionId],
  );

  // Handle node click for selection
  const onNodeClick: NodeMouseHandler<ProofNode> = useCallback(
    (_event, node) => {
      selectNode(node.id);
    },
    [selectNode],
  );

  // Handle node hover
  const onNodeMouseEnter: NodeMouseHandler<ProofNode> = useCallback(
    (_event, node) => {
      setHoveredNode(node.id);
    },
    [setHoveredNode],
  );

  const onNodeMouseLeave: NodeMouseHandler<ProofNode> = useCallback(() => {
    setHoveredNode(null);
  }, [setHoveredNode]);

  // Handle pane click to deselect
  const onPaneClick = useCallback(() => {
    selectNode(null);
  }, [selectNode]);

  // Handle drag over to allow drop
  const onDragOver = useCallback((event: React.DragEvent) => {
    event.preventDefault();
    event.dataTransfer.dropEffect = "copy";
  }, []);

  // Derive parameterless tactics from protocol (no variableName, no expression)
  const PARAMETERLESS_TACTICS = (Object.keys(TACTIC_REQUIREMENTS) as TacticType[])
    .filter(t => !TACTIC_REQUIREMENTS[t].variableName && !TACTIC_REQUIREMENTS[t].expression);

  // Handle drop to create a new tactic node or lemma node
  const onDrop = useCallback(
    (event: React.DragEvent) => {
      event.preventDefault();

      // Convert screen position to flow position
      const position = screenToFlowPosition({
        x: event.clientX,
        y: event.clientY,
      });

      // Handle tactic drops
      const tacticType = event.dataTransfer.getData("application/tactic-type") as TacticType;
      if (tacticType) {
        // Get tactic info
        const tacticInfo = TACTICS.find((t) => t.type === tacticType);
        if (!tacticInfo) return;

        // Parameterless tactics start as 'ready', others start as 'incomplete'
        const isParameterless = PARAMETERLESS_TACTICS.includes(tacticType);
        const initialStatus = isParameterless ? "ready" : "incomplete";

        // Create the tactic node
        const newNodeId = addTacticNode(
          {
            kind: "tactic",
            tacticType,
            displayName: tacticInfo.displayName,
            parameters: {},
            status: initialStatus,
          },
          position,
        );

        // Select the new node
        selectNode(newNodeId);
        clearDragState();
        return;
      }

      // Handle theorem drops
      const theoremName = event.dataTransfer.getData("application/theorem-name");
      if (theoremName) {
        const theoremType = event.dataTransfer.getData("application/theorem-type");
        const theoremKind = event.dataTransfer.getData("application/theorem-kind") as "definition" | "claim" | "proven";

        const newNodeId = addLemmaNode(
          {
            kind: "lemma",
            name: theoremName,
            type: theoremType,
            source: theoremKind || "claim",
          },
          position,
        );

        // Select the new node
        selectNode(newNodeId);
        clearDragState();
        return;
      }
    },
    [screenToFlowPosition, addTacticNode, addLemmaNode, selectNode, clearDragState],
  );

  // Validate connections before allowing them
  const handleIsValidConnection = useCallback(
    (
      connection:
        | Connection
        | {
          source: string;
          target: string;
          sourceHandle?: string | null;
          targetHandle?: string | null;
        },
    ) => {
      // Normalize the connection object
      const conn: Connection = {
        source: connection.source,
        target: connection.target,
        sourceHandle: connection.sourceHandle ?? null,
        targetHandle: connection.targetHandle ?? null,
      };

      // Basic structural validation
      if (!isValidConnection(conn, nodes)) return false;

      // Logic check: Prevent connecting to goals that are already completed or marked as todo
      const sourceNode = nodes.find((n) => n.id === conn.source);
      const targetNode = nodes.find((n) => n.id === conn.target);

      if (sourceNode?.type === "goal" && targetNode?.type === "tactic") {
        const goalData = sourceNode.data as { status?: string };
        if (goalData.status === "completed" || goalData.status === "todo") {
          return false;
        }
      }

      return true;
    },
    [nodes],
  );

  // Apply edge styles based on edge type
  const styledEdges = useMemo(() => {
    return edges.map((edge) => ({
      ...edge,
      style: getEdgeStyle(edge.data?.kind),
      animated: false, // No animated edges - use solid lines
    }));
  }, [edges]);

  // Create ghost nodes from hint state
  const ghostNodes = useMemo(() => {
    const ghosts: Node<GhostTacticNodeData>[] = [];

    for (const [goalId, hintState] of goalHints.entries()) {
      if (hintState.ghostNode && hintState.hints.length > 0) {
        const latestHint = hintState.hints[hintState.hints.length - 1];
        ghosts.push({
          id: hintState.ghostNode.id,
          type: "ghost",
          draggable: true,
          position: hintState.ghostNode.position,
          data: {
            kind: "ghost",
            goalId,
            hint: latestHint,
            isLoading: hintState.isLoading,
            onAccept: () => acceptGhostNode(goalId),
            onDismiss: () => dismissGhostNode(goalId),
            onMoreDetail: () => getMoreDetail(goalId),
          },
        });
      }
    }

    return ghosts;
  }, [goalHints, acceptGhostNode, dismissGhostNode, getMoreDetail]);

  // Compute which nodes should be hidden due to branch collapse
  const hiddenNodeIds = useMemo(() => {
    const hidden = new Set<string>();

    // Build parent-child map from edges
    const childrenMap = new Map<string, string[]>();
    edges.forEach(edge => {
      const children = childrenMap.get(edge.source) || [];
      children.push(edge.target);
      childrenMap.set(edge.source, children);
    });

    // Mark all descendants of collapsed nodes as hidden
    function markDescendants(nodeId: string) {
      const children = childrenMap.get(nodeId) || [];
      children.forEach(childId => {
        hidden.add(childId);
        markDescendants(childId);
      });
    }

    collapsedBranches.forEach(rootId => markDescendants(rootId));

    return hidden;
  }, [edges, collapsedBranches]);

  // Combine regular nodes with ghost nodes and apply hidden property
  // eslint-disable-next-line @typescript-eslint/no-explicit-any
  const allNodes = useMemo(() => {
    const visibleNodes = nodes.map(node => ({
      ...node,
      hidden: hiddenNodeIds.has(node.id)
    }));
    return [...visibleNodes, ...ghostNodes] as any[];
  }, [nodes, ghostNodes, hiddenNodeIds]);

  // Create ghost edges connecting goals to ghost nodes
  const ghostEdges = useMemo(() => {
    return ghostNodes.map((ghost) => ({
      id: `edge-ghost-${ghost.id}`,
      source: ghost.data.goalId,
      target: ghost.id,
      sourceHandle: "goal-output",
      targetHandle: "ghost-input",
      style: {
        stroke: "#a855f7",
        strokeWidth: 2,
        strokeDasharray: "5,5",
      },
      animated: true,
    }));
  }, [ghostNodes]);

  // Combine regular edges with ghost edges, hiding edges connected to hidden nodes
  const allEdges = useMemo(() => {
    const visibleStyledEdges = styledEdges.map(edge => ({
      ...edge,
      hidden: hiddenNodeIds.has(edge.source) || hiddenNodeIds.has(edge.target),
    }));
    return [...visibleStyledEdges, ...ghostEdges];
  }, [styledEdges, ghostEdges, hiddenNodeIds]);

  return (
    <div className="h-full w-full" ref={reactFlowWrapper}>
      <ReactFlow
        nodes={allNodes}
        edges={allEdges}
        onNodesChange={handleNodesChange}
        onEdgesChange={onEdgesChange}
        onConnect={handleConnect}
        isValidConnection={handleIsValidConnection}
        onNodeClick={onNodeClick}
        onNodeMouseEnter={onNodeMouseEnter}
        onNodeMouseLeave={onNodeMouseLeave}
        onPaneClick={onPaneClick}
        onDragOver={onDragOver}
        onDrop={onDrop}
        // eslint-disable-next-line @typescript-eslint/no-explicit-any
        nodeTypes={nodeTypes as any}
        edgeTypes={edgeTypes}
        nodeOrigin={NODE_ORIGIN}
        fitView
        fitViewOptions={{
          padding: 0.2,
          maxZoom: 1.5,
        }}
        minZoom={0.1}
        maxZoom={2}
        defaultEdgeOptions={{
          type: "smoothstep",
          animated: false,
        }}
        connectionLineStyle={{ stroke: "#94a3b8", strokeWidth: 2 }}
        proOptions={{
          hideAttribution: true,
        }}
      >
        <Background color="#e5e7eb" gap={16} />

        {/* Bottom-left: zoom controls + optional Reset/Expand */}
        <Panel position="bottom-left">
          <div style={{ display: 'flex', flexDirection: 'column', gap: 4 }}>
            {/* Zoom toolbar */}
            <div style={{ display: 'flex', flexDirection: 'column', background: '#fff', borderRadius: 6, boxShadow: '0 1px 4px rgba(0,0,0,0.12)', border: '1px solid #e5e7eb', overflow: 'hidden' }}>
              <button
                onClick={() => zoomIn({ duration: 200 })}
                title="Zoom in"
                style={{ padding: '6px 8px', border: 'none', background: 'none', cursor: 'pointer', color: '#374151', lineHeight: 1 }}
                onMouseEnter={e => (e.currentTarget.style.background = '#f9fafb')}
                onMouseLeave={e => (e.currentTarget.style.background = 'none')}
              >
                <svg width="13" height="13" viewBox="0 0 13 13" fill="none" stroke="currentColor" strokeWidth="1.6" strokeLinecap="round"><path d="M6.5 2v9M2 6.5h9" /></svg>
              </button>
              <div style={{ height: 1, background: '#e5e7eb' }} />
              <button
                onClick={() => zoomOut({ duration: 200 })}
                title="Zoom out"
                style={{ padding: '6px 8px', border: 'none', background: 'none', cursor: 'pointer', color: '#374151', lineHeight: 1 }}
                onMouseEnter={e => (e.currentTarget.style.background = '#f9fafb')}
                onMouseLeave={e => (e.currentTarget.style.background = 'none')}
              >
                <svg width="13" height="13" viewBox="0 0 13 13" fill="none" stroke="currentColor" strokeWidth="1.6" strokeLinecap="round"><path d="M2 6.5h9" /></svg>
              </button>
              <div style={{ height: 1, background: '#e5e7eb' }} />
              <button
                onClick={() => fitView({ padding: 0.2, duration: 300 })}
                title="Fit view"
                style={{ padding: '6px 8px', border: 'none', background: 'none', cursor: 'pointer', color: '#374151', lineHeight: 1 }}
                onMouseEnter={e => (e.currentTarget.style.background = '#f9fafb')}
                onMouseLeave={e => (e.currentTarget.style.background = 'none')}
              >
                <svg width="13" height="13" viewBox="0 0 13 13" fill="none" stroke="currentColor" strokeWidth="1.5" strokeLinecap="round"><path d="M1 4V1h3M12 4V1H9M1 9v3h3M12 9v3H9" /></svg>
              </button>
            </div>

            {/* Reset Layout / Expand All — only when relevant */}
            {hasManualPositions && (
              <button
                onClick={clearManualPositions}
                title="Reset to auto-layout"
                style={{ display: 'flex', alignItems: 'center', gap: 5, padding: '5px 8px', background: '#fff', border: '1px solid #e5e7eb', borderRadius: 6, boxShadow: '0 1px 4px rgba(0,0,0,0.12)', cursor: 'pointer', fontSize: 11, fontWeight: 500, color: '#374151' }}
              >
                <svg width="12" height="12" viewBox="0 0 20 20" fill="currentColor"><path fillRule="evenodd" d="M15.312 11.424a5.5 5.5 0 01-9.201 2.466l-.312-.311h2.433a.75.75 0 000-1.5H3.989a.75.75 0 00-.75.75v4.242a.75.75 0 001.5 0v-2.43l.31.31a7 7 0 0011.712-3.138.75.75 0 00-1.449-.39zm1.23-3.723a.75.75 0 00.219-.53V2.929a.75.75 0 00-1.5 0V5.36l-.31-.31A7 7 0 003.239 8.188a.75.75 0 101.448.389A5.5 5.5 0 0113.89 6.11l.311.31h-2.432a.75.75 0 000 1.5h4.243a.75.75 0 00.53-.219z" clipRule="evenodd" /></svg>
                Reset Layout
              </button>
            )}
            {hasCollapsedBranches && (
              <button
                onClick={expandAllBranches}
                title="Expand all branches"
                style={{ display: 'flex', alignItems: 'center', gap: 5, padding: '5px 8px', background: '#fff', border: '1px solid #e5e7eb', borderRadius: 6, boxShadow: '0 1px 4px rgba(0,0,0,0.12)', cursor: 'pointer', fontSize: 11, fontWeight: 500, color: '#374151' }}
              >
                <svg width="12" height="12" viewBox="0 0 20 20" fill="currentColor"><path fillRule="evenodd" d="M5.23 7.21a.75.75 0 011.06.02L10 11.168l3.71-3.938a.75.75 0 111.08 1.04l-4.25 4.5a.75.75 0 01-1.08 0l-4.25-4.5a.75.75 0 01.02-1.06z" clipRule="evenodd" /></svg>
                Expand All
              </button>
            )}
          </div>
        </Panel>
        {nodes.length > 8 && <MiniMap
          nodeStrokeColor={(node) => {
            if (node.type === "goal") {
              const data = node.data as { status?: string };
              if (data.status === "completed") return "#22c55e";
              if (data.status === "in-progress") return "#fbbf24";
              if (data.status === "todo") return "#e879f9";
              return "#f97316";
            }
            if (node.type === "tactic") return "#3b82f6";
            if (node.type === "lemma") return "#22c55e";
            if (node.type === "ghost") return "#a855f7"; // Purple for ghost nodes
            return "#6b7280";
          }}
          nodeColor={(node) => {
            if (node.type === "goal") {
              const data = node.data as { status?: string };
              if (data.status === "completed") return "#dcfce7";
              if (data.status === "in-progress") return "#fef3c7";
              if (data.status === "todo") return "#fce7f3";
              return "#ffedd5";
            }
            if (node.type === "tactic") return "#dbeafe";
            if (node.type === "lemma") return "#dcfce7";
            if (node.type === "ghost") return "#f3e8ff"; // Light purple for ghost nodes
            return "#f3f4f6";
          }}
          maskColor="rgba(0, 0, 0, 0.1)"
          className="!bottom-24 !right-4"
        />}
      </ReactFlow>

      {/* Delete confirmation dialog */}
      {deleteConfirmation && (
        <div className="absolute inset-0 z-50 flex items-center justify-center bg-black/50">
          <div className="mx-4 max-w-md rounded-lg bg-white p-6 shadow-xl">
            <h3 className="mb-2 text-lg font-semibold text-gray-900">
              Delete Applied Tactic?
            </h3>
            <p className="mb-4 text-sm text-gray-600">
              You are about to delete{" "}
              <strong>{deleteConfirmation.nodeName}</strong>. This will
              invalidate the current proof and you will need to restart or
              re-apply tactics.
            </p>
            <div className="flex justify-end gap-3">
              <button
                className="rounded-md px-4 py-2 text-sm font-medium text-gray-700 hover:bg-gray-100"
                onClick={handleCancelDelete}
              >
                Cancel
              </button>
              <button
                className="rounded-md bg-red-600 px-4 py-2 text-sm font-medium text-white hover:bg-red-700"
                onClick={handleConfirmDelete}
              >
                Delete Anyway
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
