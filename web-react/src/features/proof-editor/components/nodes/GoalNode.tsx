import { memo, useState } from "react";
import { Handle, Position, type NodeProps } from "@xyflow/react";
import { cn } from "@/shared/lib/utils";
import { ChevronDown, ChevronRight, Languages, Lightbulb, Loader2, X } from "lucide-react";
import type { GoalNode as GoalNodeType, ContextEntry } from "../../store/types";
import type { TacticType } from "@pie/protocol";
import {
  useUIStore,
  useGoalHintState,
  useGeneralLlmAccess,
  useProofStore,
} from "../../store";
import { useGoalDescriptionStore } from "../../store/goal-description-store";
import { fetchGoalDescription } from "../../lib/fetchGoalDescription";
import { applyTacticToGoal, applyTheoremToGoal } from "../../utils/apply-to-goal";
import { acceptsTactic, GOAL_STATUS_LABELS } from "../../utils/goal-status";
import { TacticErrorText } from "../TacticErrorText";
import { TacticForm } from "./TacticForm";

type RequestHintCallback = (goalId: string) => void;

// Set by ProofCanvas, which owns the hint system.
let requestHintCallback: RequestHintCallback | null = null;

export function setRequestHintCallback(callback: RequestHintCallback | null) {
  requestHintCallback = callback;
}

/**
 * A goal to prove: its hypotheses, its type and its status.
 *
 * An open goal takes a tactic or a theorem dropped on it. Each hypothesis has a
 * handle that connects it to a tactic.
 */
export const GoalNode = memo(function GoalNode({
  id,
  data,
}: NodeProps<GoalNodeType>) {
  const selectNode = useUIStore((s) => s.selectNode);
  const isSelected = useUIStore((s) => s.selectedNodeId === id);
  const isDragging = useUIStore((s) => s.isDragging);
  const pendingTactic = useUIStore((s) => (s.pendingTactic?.goalId === id ? s.pendingTactic : null));
  const updateNode = useProofStore((s) => s.updateNode);
  const isCollapsed = useProofStore((s) => s.collapsedBranches.has(id));
  const toggleCollapse = useProofStore((s) => s.toggleBranchCollapse);
  const [isDragOver, setIsDragOver] = useState(false);

  const isOpen = acceptsTactic(data.status);
  const stepCount = data.stepCount ?? 0;
  const isCollapsible =
    data.isSubtreeComplete && stepCount > 0 && (data.status === "completed" || data.status === "todo");

  // The source's definitions are the same for every goal; the Library lists them.
  const hypotheses = data.context.filter((e) => e.origin !== "definition" && e.origin !== "inherited");

  const handleDragOver = (e: React.DragEvent) => {
    // A goal that takes no tactic must also keep the drop from the canvas under it.
    e.stopPropagation();
    if (!isOpen) return;
    e.preventDefault();
    e.dataTransfer.dropEffect = "copy";
    setIsDragOver(true);
  };

  const handleDrop = (e: React.DragEvent) => {
    e.preventDefault();
    e.stopPropagation();
    setIsDragOver(false);
    if (!isOpen) return;

    const tacticType = e.dataTransfer.getData("application/tactic-type");
    const theoremName = e.dataTransfer.getData("application/theorem-name");
    if (tacticType) {
      applyTacticToGoal(id, tacticType as TacticType);
    } else if (theoremName) {
      applyTheoremToGoal(id, theoremName, e.dataTransfer.getData("application/theorem-type"));
    }
  };

  return (
    <div
      className={cn(
        "pe-goal",
        `is-${data.status}`,
        isSelected && "selected",
        isDragging && (isOpen ? "takes-drop" : "refuses-drop"),
        isDragOver && "drag-over",
      )}
      style={{ width: data.width }}
      onDragOver={handleDragOver}
      onDragLeave={() => setIsDragOver(false)}
      onDrop={handleDrop}
      onClick={(e) => {
        e.stopPropagation();
        selectNode(id);
      }}
    >
      <Handle type="target" position={Position.Top} id="goal-input" className="pe-handle" />

      <div className="pe-goal-head">
        {isCollapsible && (
          <button
            type="button"
            className="pe-node-btn nodrag"
            onClick={(e) => {
              e.stopPropagation();
              toggleCollapse(id);
            }}
            aria-expanded={!isCollapsed}
            aria-label={isCollapsed ? "Show the steps of this goal" : "Hide the steps of this goal"}
          >
            {isCollapsed ? <ChevronRight size={14} /> : <ChevronDown size={14} />}
          </button>
        )}
        <span className="pe-goal-title">
          {isCollapsed ? `${stepCount} step${stepCount === 1 ? "" : "s"} hidden` : "Goal"}
        </span>
        {isOpen && <HintButton goalId={id} />}
        <span className="pe-badge">{GOAL_STATUS_LABELS[data.status]}</span>
      </div>

      {hypotheses.length > 0 && (
        <div className="pe-goal-hyps">
          {hypotheses.map((entry) => (
            <Hypothesis key={entry.id} entry={entry} />
          ))}
        </div>
      )}

      <GoalType goalId={id} data={data} canTranslate={isOpen} />

      {isOpen && pendingTactic && (
        <TacticForm
          key={`${pendingTactic.tacticType} ${pendingTactic.argument}`}
          pending={pendingTactic}
          hypotheses={hypotheses}
        />
      )}

      {data.lastTacticError && (
        <div className="pe-goal-error" role="alert">
          <div className="pe-goal-error-head">
            <span>{data.lastFailedTactic ? `${data.lastFailedTactic} failed` : "Tactic failed"}</span>
            <button
              type="button"
              className="pe-node-btn nodrag"
              onClick={(e) => {
                e.stopPropagation();
                updateNode(id, { lastTacticError: undefined, lastFailedTactic: undefined });
              }}
              aria-label="Dismiss the error"
            >
              <X size={12} />
            </button>
          </div>
          <TacticErrorText error={data.lastTacticError} />
        </div>
      )}

      {isDragOver && <div className="pe-drop-note">Drop here to apply</div>}

      <Handle type="source" position={Position.Bottom} id="goal-output" className="pe-handle" />
    </div>
  );
});

GoalNode.displayName = "GoalNode";

function HintButton({ goalId }: { goalId: string }) {
  const hintState = useGoalHintState(goalId);
  return (
    <button
      type="button"
      className="pe-node-btn nodrag"
      onClick={(e) => {
        e.stopPropagation();
        requestHintCallback?.(goalId);
      }}
      disabled={hintState?.isLoading}
      title={hintState?.error ? `The last hint failed: ${hintState.error}` : "Get a hint"}
      aria-label="Get a hint"
    >
      {hintState?.isLoading ? <Loader2 size={14} className="animate-spin" /> : <Lightbulb size={14} />}
    </button>
  );
}

/** ⊢ and the goal's type, or its translation into English. */
function GoalType({
  goalId,
  data,
  canTranslate,
}: {
  goalId: string;
  data: GoalNodeType["data"];
  canTranslate: boolean;
}) {
  const generalLlm = useGeneralLlmAccess();
  const description = useGoalDescriptionStore((s) => s.descriptions.get(goalId));
  const [isTranslated, setIsTranslated] = useState(false);

  const handleTranslate = (e: React.MouseEvent) => {
    e.stopPropagation();
    setIsTranslated(!isTranslated);
    if (!isTranslated && generalLlm && !description?.text && !description?.isLoading) {
      void fetchGoalDescription(goalId, data, generalLlm);
    }
  };

  return (
    <div className="pe-goal-type">
      <span className="turnstile">⊢</span>
      {!isTranslated ? (
        <span className="type">{data.goalType}</span>
      ) : description?.error ? (
        <span className="err">{description.error}</span>
      ) : (
        <span className="prose">{description?.text ?? "Translating…"}</span>
      )}
      {generalLlm && (canTranslate || isTranslated) && (
        <button
          type="button"
          className="pe-node-btn nodrag"
          onClick={handleTranslate}
          title={isTranslated ? "Show the type in Pie" : "Show in plain English"}
          aria-label={isTranslated ? "Show the type in Pie" : "Show in plain English"}
          aria-pressed={isTranslated}
        >
          <Languages size={14} />
        </button>
      )}
    </div>
  );
}

/** One hypothesis. Those this goal introduced stand out from the inherited ones. */
function Hypothesis({ entry }: { entry: ContextEntry }) {
  return (
    <div className={cn("pe-hyp", entry.isNew && "new")} title={`${entry.name} : ${entry.type}`}>
      <span className="name">{entry.name}</span>
      <span className="type">: {entry.type}</span>
      {entry.origin === "inductive-hypothesis" && <span className="pe-kindtag">ih</span>}
      <Handle type="source" position={Position.Right} id={`ctx-${entry.id}`} className="pe-handle hyp" />
    </div>
  );
}
