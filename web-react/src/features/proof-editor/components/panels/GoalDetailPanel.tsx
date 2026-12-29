import { useEffect } from "react";
import { useProofStore, useUIStore } from "../../store";
import { useGeneralLlmAccess } from "../../store/hint-store";
import { useGoalDescriptionStore } from "../../store/goal-description-store";
import { fetchGoalDescription } from "../../lib/fetchGoalDescription";
import type { ContextEntry, GoalNode } from "../../store/types";
import { GOAL_STATUS_LABELS } from "../../utils/goal-status";
import { cn } from "@/shared/lib/utils";

/** The message inside a JSON error body, or the text as it is. */
function parseErrorMessage(raw: string): string {
  try {
    const parsed = JSON.parse(raw);
    return parsed?.error?.message ?? parsed?.message ?? parsed?.error?.status ?? raw;
  } catch {
    return raw;
  }
}

/** Details of the selected goal: its type, its hypotheses, and what the source defines. */
export function GoalDetailPanel() {
  const selectedNodeId = useUIStore((s) => s.selectedNodeId);
  const node = useProofStore((s) =>
    s.nodes.find((n): n is GoalNode => n.id === selectedNodeId && n.type === "goal"),
  );
  if (!node) return null;

  const { data } = node;
  const isGlobal = (e: ContextEntry) => e.origin === "definition" || e.origin === "inherited";
  const hypotheses = data.context.filter((e) => !isGlobal(e));
  const definitions = data.context.filter(isGlobal);
  // The unfolded type comes with line breaks, which alone are no difference.
  const unfoldedType = data.expandedGoalType?.replace(/\s+/g, " ");

  return (
    <>
      <section className="pe-d-section">
        <h4>
          Goal
          <span className={`pe-badge is-${data.status}`}>{GOAL_STATUS_LABELS[data.status]}</span>
        </h4>
        <div className="pe-big-type">{data.goalType}</div>
        {unfoldedType && unfoldedType !== data.goalType && (
          <details className="pe-more">
            <summary>With definitions unfolded</summary>
            <div className="pe-big-type">{unfoldedType}</div>
          </details>
        )}
      </section>

      <section className="pe-d-section">
        <h4>Hypotheses</h4>
        {hypotheses.length > 0
          ? hypotheses.map((entry) => <ContextRow key={entry.id} entry={entry} />)
          : <p className="pe-note">None yet.</p>}
      </section>

      <Description node={node} />

      {definitions.length > 0 && (
        <details className="pe-d-section pe-more">
          <summary>Definitions and theorems ({definitions.length})</summary>
          {definitions.map((entry) => <ContextRow key={entry.id} entry={entry} />)}
        </details>
      )}
    </>
  );
}

function ContextRow({ entry }: { entry: ContextEntry }) {
  return (
    <div className={cn("pe-ctx-row", entry.isNew && entry.origin !== "definition" && "new")}>
      <span className="name">{entry.name}</span>
      <span className="type">: {entry.type}</span>
      {entry.origin === "inductive-hypothesis" && <span className="pe-kindtag">ih</span>}
    </div>
  );
}

/** The goal in English. Asked for as soon as the goal is shown, if a model is configured. */
function Description({ node }: { node: GoalNode }) {
  const { id, data } = node;
  const generalLlm = useGeneralLlmAccess();
  const description = useGoalDescriptionStore((s) => s.descriptions.get(id));

  useEffect(() => {
    if (generalLlm && !description) void fetchGoalDescription(id, data, generalLlm);
  }, [id, data, generalLlm, description]);

  if (!generalLlm) return null;

  return (
    <section className="pe-d-section">
      <h4>
        In plain English
        <button
          type="button"
          className="pe-link"
          onClick={() => void fetchGoalDescription(id, data, generalLlm)}
          disabled={!description || description.isLoading}
        >
          Refresh
        </button>
      </h4>
      {description?.error
        ? <p className="pe-err-text">{parseErrorMessage(description.error)}</p>
        : <p>{description?.text ?? "Translating…"}</p>}
    </section>
  );
}
