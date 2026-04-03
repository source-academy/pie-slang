import { useCallback, useEffect } from "react";
import { useProofStore, useUIStore } from "../../store";
import { useGeneralLlmAccess } from "../../store/hint-store";
import { useGoalDescriptionStore } from "../../store/goal-description-store";
import { describeGoalBrowser } from "../../lib/describeGoalBrowser";
import type { GoalNode } from "../../store/types";
import { cn } from "@/shared/lib/utils";
import { RefreshCw, Sparkles, AlertCircle } from "lucide-react";

// ---------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------

/** Extract a clean human-readable message from a raw error string. */
function parseErrorMessage(raw: string): string {
  try {
    const parsed = JSON.parse(raw);
    const msg: string | undefined =
      parsed?.error?.message ?? parsed?.message ?? parsed?.error?.status;
    if (msg) return msg;
  } catch {
    // not JSON — fall through
  }
  return raw;
}

/**
 * GoalDetailPanel Component
 *
 * Shows detailed information about the selected goal node.
 * Displayed as a side panel when a goal is selected.
 */
export function GoalDetailPanel() {
  const selectedNodeId = useUIStore((s) => s.selectedNodeId);
  const nodes = useProofStore((s) => s.nodes);
  const selectNode = useUIStore((s) => s.selectNode);

  // AI / description state
  const generalLlm = useGeneralLlmAccess();
  const setLoading = useGoalDescriptionStore((s) => s.setLoading);
  const setDescription = useGoalDescriptionStore((s) => s.setDescription);
  const setError = useGoalDescriptionStore((s) => s.setError);
  const descEntry = useGoalDescriptionStore((s) =>
    selectedNodeId ? s.descriptions.get(selectedNodeId) : undefined,
  );

  // Find the selected node
  const selectedNode = nodes.find(
    (n): n is GoalNode => n.id === selectedNodeId && n.type === "goal",
  );

  // ---------------------------------------------------------------------------
  // Description fetching — translates the specific subgoal type + context
  // into plain English via DeepSeek.
  // ---------------------------------------------------------------------------
  // A request is never dropped when the selection moves on: the store is keyed
  // by node, so a late answer still belongs to its own goal, and dropping it
  // would leave that goal's entry loading forever.
  const fetchDescription = useCallback(
    async (nodeId: string) => {
      if (!generalLlm || !selectedNode) return;

      setLoading(nodeId);
      try {
        const contextEntries = selectedNode.data.context.map((c) => ({
          name: c.name,
          type: c.type,
        }));
        const text = await describeGoalBrowser(
          selectedNode.data.goalType,
          contextEntries,
          generalLlm,
        );
        setDescription(nodeId, text);
      } catch (e) {
        setError(nodeId, e instanceof Error ? e.message : String(e));
      }
    },
    [generalLlm, selectedNode, setLoading, setDescription, setError],
  );

  // Lazily trigger on first open of this goal's panel
  useEffect(() => {
    if (!selectedNodeId || !selectedNode) return;
    if (!generalLlm) return;
    // Only auto-fetch if we have no cached entry for this node yet
    if (!descEntry) {
      fetchDescription(selectedNodeId);
    }
  }, [
    selectedNodeId,
    selectedNode,
    generalLlm,
    descEntry,
    fetchDescription,
  ]);

  // ---------------------------------------------------------------------------
  // Render
  // ---------------------------------------------------------------------------
  if (!selectedNode) {
    return (
      <div className="w-80 border-l bg-gray-50 p-4">
        <p className="text-sm text-gray-500">Click on a goal to see details</p>
      </div>
    );
  }

  const { data } = selectedNode;

  const statusColors: Record<string, string> = {
    todo: "bg-goal-pending",
    pending: "bg-goal-pending",
    "in-progress": "bg-goal-current",
    completed: "bg-goal-complete",
  };

  return (
    <div className="w-80 border-l bg-white overflow-y-auto">
      {/* Header */}
      <div className="flex items-center justify-between border-b p-4">
        <h2 className="font-semibold">Goal Details</h2>
        <button
          onClick={() => selectNode(null)}
          className="rounded p-1 text-gray-400 hover:bg-gray-100 hover:text-gray-600"
        >
          <svg
            className="h-5 w-5"
            fill="none"
            viewBox="0 0 24 24"
            stroke="currentColor"
          >
            <path
              strokeLinecap="round"
              strokeLinejoin="round"
              strokeWidth={2}
              d="M6 18L18 6M6 6l12 12"
            />
          </svg>
        </button>
      </div>

      {/* Status */}
      <div className="border-b p-4">
        <div className="mb-1 text-xs font-medium text-gray-500">Status</div>
        <div className="flex items-center gap-2">
          <span
            className={cn("h-3 w-3 rounded-full", statusColors[data.status])}
          />
          <span className="text-sm font-medium capitalize">
            {data.status === "in-progress" ? "Current" : data.status}
          </span>
        </div>
      </div>

      {/* Goal Type */}
      <div className="border-b p-4">
        <div className="mb-2 text-xs font-medium text-gray-500">Goal Type</div>
        <div className="rounded bg-gray-50 p-3 font-mono text-sm break-all">
          {data.goalType}
        </div>
        {data.expandedGoalType ? (
          <details className="mt-2">
            <summary className="cursor-pointer text-xs text-gray-500 hover:text-gray-700">
              Show expanded type
            </summary>
            <div className="mt-2 rounded bg-gray-100 p-3 font-mono text-xs text-gray-600 break-all">
              {data.expandedGoalType as string}
            </div>
          </details>
        ) : null}
      </div>

      {/* Overview (AI-generated description) */}
      <div className="border-b p-4">
        <div className="mb-2 flex items-center justify-between">
          <div className="flex items-center gap-1.5">
            <Sparkles className="h-3.5 w-3.5 text-purple-500" />
            <span className="text-xs font-medium text-gray-500">Overview</span>
          </div>
          {generalLlm && (
            <button
              onClick={() => selectedNodeId && fetchDescription(selectedNodeId)}
              disabled={descEntry?.isLoading}
              title="Refresh description"
              className={cn(
                "flex items-center gap-1 rounded px-2 py-0.5 text-xs font-medium transition-colors",
                "border border-purple-200 bg-purple-50 text-purple-700",
                "hover:bg-purple-100 hover:border-purple-300",
                "disabled:cursor-not-allowed disabled:opacity-50",
              )}
            >
              <RefreshCw
                className={cn(
                  "h-3 w-3",
                  descEntry?.isLoading && "animate-spin",
                )}
              />
              {descEntry?.isLoading ? "Generating…" : "Refresh"}
            </button>
          )}
        </div>

        {!generalLlm ? (
          <p className="text-xs text-gray-400 italic">
            Configure a General LLM API key (DeepSeek) in AI Settings to enable goal
            descriptions.
          </p>
        ) : !selectedNode ? (
          <p className="text-xs text-gray-400 italic">
            Select a goal to generate a description.
          </p>
        ) : descEntry?.isLoading ? (
          <div className="flex items-center gap-2 text-xs text-purple-600">
            <RefreshCw className="h-3 w-3 animate-spin" />
            Generating description…
          </div>
        ) : descEntry?.error ? (
          <div className="flex items-start gap-2 rounded-md border border-red-200 bg-red-50 px-3 py-2">
            <AlertCircle className="mt-0.5 h-3.5 w-3.5 shrink-0 text-red-500" />
            <p className="text-xs leading-snug text-red-700">
              {parseErrorMessage(descEntry.error)}
            </p>
          </div>
        ) : descEntry?.text ? (
          <p className="text-sm leading-relaxed text-gray-700">
            {descEntry.text}
          </p>
        ) : (
          <p className="text-xs text-gray-400 italic">Fetching…</p>
        )}
      </div>

      {/* Scope / Environment — Global vs Local partitions */}
      <div className="p-4">
        <div className="mb-2 text-xs font-medium text-gray-500">
          Scope ({data.context.length} binding
          {data.context.length !== 1 ? "s" : ""})
        </div>
        {data.context.length === 0 ? (
          <p className="text-sm text-gray-400 italic">No bindings in scope</p>
        ) : (
          <div className="space-y-2">
            {/* Global bindings (definitions & theorems) */}
            {(() => {
              const globalEntries = data.context.filter((e) => e.origin === "definition" || e.origin === "inherited");
              const localEntries = data.context.filter((e) => e.origin !== "definition" && e.origin !== "inherited");
              return (
                <>
                  {globalEntries.length > 0 && (
                    <>
                      <div className="flex items-center gap-1.5">
                        <span className="text-[10px] font-semibold text-purple-500 tracking-wide">GLOBAL</span>
                        <span className="text-[10px] text-gray-400">— definitions & theorems</span>
                      </div>
                      {globalEntries.map((entry) => (
                        <div key={entry.id} className="rounded border border-purple-100 bg-purple-50/50 p-2">
                          <div className="flex items-center justify-between">
                            <span className="font-mono text-sm font-semibold text-purple-700">
                              {entry.name}
                            </span>
                            <span className="rounded px-1.5 py-0.5 text-[10px] bg-purple-200 text-purple-700">
                              def
                            </span>
                          </div>
                          <div className="mt-1 font-mono text-xs text-purple-500">
                            : {entry.type}
                          </div>
                        </div>
                      ))}
                    </>
                  )}
                  {globalEntries.length > 0 && localEntries.length > 0 && (
                    <div className="border-t border-dashed border-blue-200 my-1" />
                  )}
                  {localEntries.length > 0 && (
                    <>
                      <div className="flex items-center gap-1.5">
                        <span className="text-[10px] font-semibold text-blue-500 tracking-wide">LOCAL</span>
                        <span className="text-[10px] text-gray-400">— this proof only</span>
                      </div>
                      {localEntries.map((entry) => {
                        const isNew = !!entry.isNew;
                        const tag = entry.origin === "inductive-hypothesis"
                          ? { badge: "ih", badgeBg: "bg-orange-200 text-orange-700" }
                          : isNew
                            ? { badge: "new", badgeBg: "bg-emerald-200 text-emerald-700" }
                            : { badge: "local", badgeBg: "bg-blue-200 text-blue-700" };
                        return (
                          <div key={entry.id} className={cn(
                            "rounded border p-2",
                            isNew ? "border-emerald-200 bg-emerald-50" : "border-blue-100 bg-blue-50/50"
                          )}>
                            <div className="flex items-center justify-between">
                              <div className="flex items-center gap-1.5">
                                {isNew && <span className="text-emerald-500 text-xs font-bold">+</span>}
                                <span className={cn(
                                  "font-mono text-sm font-semibold",
                                  isNew ? "text-emerald-700" : "text-blue-700"
                                )}>
                                  {entry.name}
                                </span>
                              </div>
                              <span className={cn("rounded px-1.5 py-0.5 text-[10px]", tag.badgeBg)}>
                                {tag.badge}
                              </span>
                            </div>
                            <div className={cn("mt-1 font-mono text-xs", isNew ? "text-emerald-600" : "text-blue-500")}>
                              : {entry.type}
                            </div>
                          </div>
                        );
                      })}
                    </>
                  )}
                </>
              );
            })()}
          </div>
        )}
      </div>

      {/* Parent Goal */}
      {data.parentGoalId && (
        <div className="border-t p-4">
          <div className="mb-1 text-xs font-medium text-gray-500">
            Parent Goal
          </div>
          <button
            onClick={() => selectNode(data.parentGoalId!)}
            className="text-sm text-blue-600 hover:underline"
          >
            Go to parent →
          </button>
        </div>
      )}

      {/* Node ID (for debugging) */}
      <div className="border-t p-4">
        <div className="mb-1 text-xs font-medium text-gray-500">Node ID</div>
        <code className="text-xs text-gray-400">{selectedNode.id}</code>
      </div>
    </div>
  );
}
