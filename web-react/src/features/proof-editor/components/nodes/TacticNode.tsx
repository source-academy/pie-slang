import { memo, useState } from "react";
import { Handle, Position, type NodeProps } from "@xyflow/react";
import { cn } from "@/shared/lib/utils";
import { useProofStore } from "../../store";
import type { TacticNode as TacticNodeType } from "../../store/types";
import { TACTIC_REQUIREMENTS } from "@pie/protocol";
import { getTactic } from "../../data/tactics";
import { applyTactic as triggerApplyTactic } from "../../utils/tactic-callback";
import { TacticErrorText } from "../TacticErrorText";

/**
 * A tactic, applied to a goal or still loose on the canvas.
 *
 * The left handle takes the variable to eliminate, or a variable or lemma that
 * becomes the expression.
 */
export const TacticNode = memo(function TacticNode({
  id,
  data,
  selected,
}: NodeProps<TacticNodeType>) {
  const { variableName: needsVariable, expression: needsExpression } = TACTIC_REQUIREMENTS[data.tacticType];
  // The name of an applied tactic already includes its arguments.
  const argument =
    data.status === "applied" ? undefined : (data.parameters.expression ?? data.parameters.variableName);

  return (
    <div className={cn("pe-tactic", `is-${data.status}`, selected && "selected")}>
      <Handle type="target" position={Position.Top} id="goal-input" className="pe-handle" />
      {(needsVariable || needsExpression) && data.status !== "applied" && (
        <Handle type="target" position={Position.Left} id="context-input" className="pe-handle" />
      )}

      <div className="pe-tactic-name" title={data.displayName}>{data.displayName}</div>

      {data.status === "incomplete" && needsExpression && <ExpressionInput nodeId={id} data={data} />}
      {data.status === "incomplete" && needsVariable && (
        <p className="pe-note">Connect a hypothesis of a goal to the left side.</p>
      )}
      {data.status !== "incomplete" && argument && !data.displayName.includes(argument) && (
        <div className="pe-tactic-arg" title={argument}>{argument}</div>
      )}

      {data.status === "error" && (data.errorDetail || data.errorMessage) && (
        <div className="pe-tactic-error">
          <TacticErrorText error={data.errorDetail ?? { kind: "generic", message: data.errorMessage! }} />
        </div>
      )}

      <Handle type="source" position={Position.Bottom} id="tactic-output" className="pe-handle" />
    </div>
  );
});

TacticNode.displayName = "TacticNode";

function ExpressionInput({ nodeId, data }: { nodeId: string; data: TacticNodeType["data"] }) {
  const [value, setValue] = useState(data.parameters.expression ?? "");
  const updateNode = useProofStore((s) => s.updateNode);
  const { tacticType, connectedGoalId } = data;
  const { argument } = getTactic(tacticType);

  const submit = (e: React.FormEvent) => {
    e.preventDefault();
    const expression = value.trim();
    if (!expression) return;
    updateNode(nodeId, { parameters: { expression }, status: "ready" });
    if (connectedGoalId) void triggerApplyTactic(connectedGoalId, tacticType, { expression }, nodeId);
  };

  return (
    <form className="pe-tactic-form nodrag nokey" onSubmit={submit}>
      <input
        className="pe-input"
        value={value}
        onChange={(e) => setValue(e.target.value)}
        aria-label={argument?.label}
        placeholder={argument?.label}
        autoComplete="off"
        spellCheck={false}
        autoFocus
      />
      <div className="pe-form-actions">
        <button type="submit" className="pe-btn primary" disabled={!value.trim()}>
          {connectedGoalId ? "Apply" : "Set"}
        </button>
      </div>
    </form>
  );
}
