import { useCallback, useMemo, useEffect, useRef, useState } from "react";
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

import { Dialog } from "@/shared/components/Dialog";
import { useProofStore, useUIStore, isValidConnection, useClearManualPositions, useHasManualPositions, useCollapsedBranches, useHasCollapsedBranches, useExpandAllBranches } from "../store";
import { nodeTypes } from "./nodes";
import { setRequestHintCallback } from "./nodes/GoalNode";
import type {
  ProofNode,
  GoalNode,
  TacticNode,
  LemmaNode,
} from "../store/types";
import type { TacticType } from "@pie/protocol";
import { TACTIC_REQUIREMENTS } from "@pie/protocol";
import type { GhostTacticNodeData } from "./nodes/GhostTacticNode";
import { useHintSystem } from "../hooks/useHintSystem";
import { useHintStore } from "../store/hint-store";
import { TACTICS } from "../data/tactics";
import { applyTactic as triggerApplyTactic } from "../utils/tactic-callback";
import { acceptsTactic } from "../utils/goal-status";

// Nodes are placed by their top centre so parents and children line up
// whatever width their content gives them.
const NODE_ORIGIN: [number, number] = [0.5, 0];

const EDGE_STYLE = { stroke: "var(--pe-edge)", strokeWidth: 1.5 };
const HINT_EDGE_STYLE = { stroke: "var(--pe-accent)", strokeWidth: 1.5, strokeDasharray: "5,5" };

function miniMapColor(node: Node): string {
  if (node.type === "ghost") return "var(--pe-accent)";
  if (node.type !== "goal") return "var(--pe-edge)";
  switch ((node as GoalNode).data.status) {
    case "completed": return "var(--pe-ok)";
    case "in-progress":
    case "todo": return "var(--pe-warn)";
    default: return "var(--pe-line)";
  }
}

/**
 * ProofCanvas Component
 *
 * The main proof visualization canvas using React Flow.
 * Renders the proof tree with custom goal, tactic, and lemma nodes.
 */
export function ProofCanvas({ emptyMessage }: { emptyMessage: string }) {
  const { screenToFlowPosition, zoomIn, zoomOut, fitView, getViewport, setViewport } = useReactFlow();
  const canvasRef = useRef<HTMLDivElement>(null);

  // The deletion that waits for the user's answer.
  const [deletion, setDeletion] = useState<{
    nodeName: string;
    answer: (isConfirmed: boolean) => void;
  } | null>(null);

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

  // The argument form and its error make a goal taller, which can push the
  // input and its buttons below the canvas.
  const pendingGoalId = useUIStore((s) => s.pendingTactic?.goalId);
  const pendingError = nodes.find((n): n is GoalNode => n.id === pendingGoalId && n.type === "goal")?.data.lastTacticError;
  useEffect(() => {
    if (!pendingGoalId) return;
    const frame = requestAnimationFrame(() => {
      const canvas = canvasRef.current;
      const goal = canvas?.querySelector(`.react-flow__node[data-id="${CSS.escape(pendingGoalId)}"]`);
      if (!canvas || !goal) return;
      const hidden = goal.getBoundingClientRect().bottom + 16 - canvas.getBoundingClientRect().bottom;
      if (hidden <= 0) return;
      const { x, y, zoom } = getViewport();
      void setViewport({ x, y: y - hidden, zoom }, { duration: 200 });
    });
    return () => cancelAnimationFrame(frame);
  }, [pendingGoalId, pendingError, getViewport, setViewport]);

  useEffect(() => {
    setRequestHintCallback(requestHint);
    return () => setRequestHintCallback(null);
  }, [requestHint]);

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
      if (changes.length > 0) onNodesChange(changes);
    },
    [onNodesChange],
  );

  // Asks before a step of the proof is deleted. React Flow waits for the answer
  // with the node's edges too, so that cancelling keeps everything.
  const handleBeforeDelete = useCallback(
    ({ nodes: deleted }: { nodes: ProofNode[] }): Promise<boolean> => {
      const step = deleted.find((n) =>
        n.type === "tactic" ? n.data.status === "applied" : n.type === "goal" && n.data.status === "completed",
      );
      if (!step) return Promise.resolve(true);
      return new Promise((resolve) => {
        setDeletion({
          nodeName: step.type === "tactic" ? step.data.displayName : "this proved goal",
          answer: (isConfirmed) => {
            setDeletion(null);
            resolve(isConfirmed);
          },
        });
      });
    },
    [],
  );

  /**
   * Enhanced onConnect handler that:
   * 1. Creates the visual edge (via store)
   * 2. Detects goal↔tactic connections
   * 3. Updates tactic's connectedGoalId
   * 4. Triggers tactic application if tactic is ready
   *
   * Connecting a goal and a lemma, in either direction, proves the goal with the lemma.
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

        const expression = lemmaNode.data.name;
        const parameters = { ...tacticNode.data.parameters, expression };
        updateNode(tacticNode.id, { parameters, status: "ready" });

        if (tacticNode.data.connectedGoalId) {
          await triggerApplyTactic(
            tacticNode.data.connectedGoalId,
            tacticNode.data.tacticType,
            parameters,
            tacticNode.id,
          );
        }
        return;
      }
      // Goal and lemma, in either direction. A lemma that still needs
      // arguments is rejected with a message that says how to give them.
      else if (sourceNode.type === "goal" && targetNode.type === "lemma") {
        await triggerApplyTactic(sourceNode.id, "exact", { expression: targetNode.data.name });
        return;
      } else if (sourceNode.type === "lemma" && targetNode.type === "goal") {
        await triggerApplyTactic(targetNode.id, "exact", { expression: sourceNode.data.name });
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
          const { tacticType } = tacticNode.data;
          const parameters = TACTIC_REQUIREMENTS[tacticType].expression
            ? { ...tacticNode.data.parameters, expression: contextEntry.name }
            : {
                ...tacticNode.data.parameters,
                targetContextId: contextVarId,
                variableName: contextEntry.name,
              };
          updateNode(tacticNode.id, {
            parameters,
            connectedGoalId: goalNode.id,
            // Update status to 'ready' if this was the missing parameter
            status: "ready",
          });

          await triggerApplyTactic(goalNode.id, tacticType, parameters, tacticNode.id);
        }
        return;
      }

      // Handle goal-to-tactic edge: update connectedGoalId and maybe apply
      updateNode(tacticNode.id, {
        connectedGoalId: goalNode.id,
      });

      // If tactic is already 'ready' (params complete), apply it
      if (tacticNode.data.status === "ready") {
        await triggerApplyTactic(
          goalNode.id,
          tacticNode.data.tacticType,
          tacticNode.data.parameters,
          tacticNode.id, // Pass tactic node ID for error handling
        );
      }
    },
    [nodes, storeOnConnect, updateNode],
  );

  // Handle node click for selection. A hint stands for its goal.
  const onNodeClick: NodeMouseHandler = useCallback(
    (_event, node) => {
      selectNode(node.type === "ghost" ? (node.data as GhostTacticNodeData).goalId : node.id);
    },
    [selectNode],
  );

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
        return;
      }

      // Handle theorem drops
      const theoremName = event.dataTransfer.getData("application/theorem-name");
      if (theoremName) {
        const theoremType = event.dataTransfer.getData("application/theorem-type");

        const newNodeId = addLemmaNode(
          {
            kind: "lemma",
            name: theoremName,
            type: theoremType,
            source: "proven",
          },
          position,
        );

        // Select the new node
        selectNode(newNodeId);
        return;
      }
    },
    [screenToFlowPosition, addTacticNode, addLemmaNode, selectNode],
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

      // Logic check: only an open goal takes a tactic
      const sourceNode = nodes.find((n) => n.id === conn.source);
      const targetNode = nodes.find((n) => n.id === conn.target);

      if (sourceNode?.type === "goal" && targetNode?.type === "tactic") {
        return acceptsTactic(sourceNode.data.status);
      }

      return true;
    },
    [nodes],
  );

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

  // A new hint opens below its goal, which can be outside the view.
  const newestHint = ghostNodes.at(-1);
  const newestHintId = newestHint?.id;
  const hintedGoalId = newestHint?.data.goalId;
  useEffect(() => {
    if (!newestHintId || !hintedGoalId) return;
    const frame = requestAnimationFrame(() => {
      fitView({ nodes: [{ id: hintedGoalId }, { id: newestHintId }], padding: 0.2, maxZoom: 1, duration: 200 });
    });
    return () => cancelAnimationFrame(frame);
  }, [newestHintId, hintedGoalId, fitView]);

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
      style: HINT_EDGE_STYLE,
    }));
  }, [ghostNodes]);

  // Combine regular edges with ghost edges, hiding edges connected to hidden nodes
  const allEdges = useMemo(() => {
    const treeEdges = edges.map(edge => ({
      ...edge,
      style: EDGE_STYLE,
      hidden: hiddenNodeIds.has(edge.source) || hiddenNodeIds.has(edge.target),
    }));
    return [...treeEdges, ...ghostEdges];
  }, [edges, ghostEdges, hiddenNodeIds]);

  return (
    <div ref={canvasRef} className="relative h-full w-full">
      <ReactFlow
        nodes={allNodes}
        edges={allEdges}
        onNodesChange={handleNodesChange}
        onBeforeDelete={handleBeforeDelete}
        onEdgesChange={onEdgesChange}
        onConnect={handleConnect}
        isValidConnection={handleIsValidConnection}
        onNodeClick={onNodeClick}
        onPaneClick={onPaneClick}
        onDragOver={onDragOver}
        onDrop={onDrop}
        // eslint-disable-next-line @typescript-eslint/no-explicit-any
        nodeTypes={nodeTypes as any}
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
        connectionLineStyle={EDGE_STYLE}
        proOptions={{
          hideAttribution: true,
        }}
      >
        <Background color="var(--pe-line)" gap={16} />

        {/* Bottom-left: zoom controls + optional Reset/Expand */}
        <Panel position="bottom-left">
          <div style={{ display: 'flex', flexDirection: 'column', alignItems: 'flex-start', gap: 4 }}>
            {/* Zoom toolbar */}
            <div className="pe-zoom">
              <button
                onClick={() => zoomIn({ duration: 200 })}
                title="Zoom in" aria-label="Zoom in"
              >
                <svg width="13" height="13" viewBox="0 0 13 13" fill="none" stroke="currentColor" strokeWidth="1.6" strokeLinecap="round"><path d="M6.5 2v9M2 6.5h9" /></svg>
              </button>
              <button
                onClick={() => zoomOut({ duration: 200 })}
                title="Zoom out" aria-label="Zoom out"
              >
                <svg width="13" height="13" viewBox="0 0 13 13" fill="none" stroke="currentColor" strokeWidth="1.6" strokeLinecap="round"><path d="M2 6.5h9" /></svg>
              </button>
              <button
                onClick={() => fitView({ padding: 0.2, duration: 300 })}
                title="Fit view" aria-label="Fit view"
              >
                <svg width="13" height="13" viewBox="0 0 13 13" fill="none" stroke="currentColor" strokeWidth="1.5" strokeLinecap="round"><path d="M1 4V1h3M12 4V1H9M1 9v3h3M12 9v3H9" /></svg>
              </button>
            </div>

            {/* Reset layout / Expand all — only when relevant */}
            {hasManualPositions && (
              <button
                onClick={clearManualPositions}
                title="Reset to auto-layout"
                className="pe-canvas-btn"
              >
                <svg width="12" height="12" viewBox="0 0 20 20" fill="currentColor"><path fillRule="evenodd" d="M15.312 11.424a5.5 5.5 0 01-9.201 2.466l-.312-.311h2.433a.75.75 0 000-1.5H3.989a.75.75 0 00-.75.75v4.242a.75.75 0 001.5 0v-2.43l.31.31a7 7 0 0011.712-3.138.75.75 0 00-1.449-.39zm1.23-3.723a.75.75 0 00.219-.53V2.929a.75.75 0 00-1.5 0V5.36l-.31-.31A7 7 0 003.239 8.188a.75.75 0 101.448.389A5.5 5.5 0 0113.89 6.11l.311.31h-2.432a.75.75 0 000 1.5h4.243a.75.75 0 00.53-.219z" clipRule="evenodd" /></svg>
                Reset layout
              </button>
            )}
            {hasCollapsedBranches && (
              <button
                onClick={expandAllBranches}
                title="Expand all branches"
                className="pe-canvas-btn"
              >
                <svg width="12" height="12" viewBox="0 0 20 20" fill="currentColor"><path fillRule="evenodd" d="M5.23 7.21a.75.75 0 011.06.02L10 11.168l3.71-3.938a.75.75 0 111.08 1.04l-4.25 4.5a.75.75 0 01-1.08 0l-4.25-4.5a.75.75 0 01.02-1.06z" clipRule="evenodd" /></svg>
                Expand all
              </button>
            )}
          </div>
        </Panel>
        {/* The overview would cover the form of a goal in its corner. */}
        {nodes.length > 8 && !pendingGoalId && <MiniMap
          nodeColor={miniMapColor}
          pannable
          ariaLabel="Overview of the proof"
        />}
      </ReactFlow>

      {!sessionId && (
        <div className="pe-canvas-empty">{emptyMessage}</div>
      )}

      {deletion && (
        <Dialog title={`Delete ${deletion.nodeName}?`} onClose={() => deletion.answer(false)}>
          <p>The canvas then no longer shows the whole proof, and you will have to restart it.</p>
          <div className="pe-form-actions">
            <button className="pe-btn" onClick={() => deletion.answer(false)}>Cancel</button>
            <button className="pe-btn danger" onClick={() => deletion.answer(true)}>Delete</button>
          </div>
        </Dialog>
      )}
    </div>
  );
}
