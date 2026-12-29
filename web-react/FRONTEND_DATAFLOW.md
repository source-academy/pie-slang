# Pie Proof Editor — Frontend Data Flow (Runtime Rendering Order)

> For the high-level architecture overview, see [ARCHITECTURE.md](./ARCHITECTURE.md).

## Table of Contents

- [Stage 0: Module Loading](#stage-0-module-loading)
- [Stage 1: React Tree Initial Render](#stage-1-react-tree-initial-render)
- [Stage 2: AppContent Initialization](#stage-2-appcontent-initialization)
- [Stage 3: User Selects Example](#stage-3-user-selects-example)
- [Stage 4: Start Proof Session](#stage-4-start-proof-session)
- [Stage 5: syncFromWorker — ProofTree to React Flow](#stage-5-syncfromworker)
- [Stage 6: React Flow Rendering](#stage-6-react-flow-rendering)
- [Stage 7: Drag & Drop Tactic](#stage-7-drag--drop-tactic)
- [Stage 8: triggerApplyTactic Callback](#stage-8-triggerapplytactic-callback)
- [Stage 9: Wire Connection (onConnect)](#stage-9-wire-connection)
- [Stage 10: AI Hint Flow](#stage-10-ai-hint-flow)
- [Stage 11: Subtree Collapse](#stage-11-subtree-collapse)
- [Stage 12: Proof Script Generation](#stage-12-proof-script-generation)

---

## Stage 0: Module Loading

```
Vite bundle loads
  ├── worker-client.ts executes immediately:
  │     ├── new ProofWorkerConstructor(), new DiagnosticsWorkerConstructor() → create Web Worker threads
  │     └── Comlink.wrap<ProofWorkerAPI>() → creates typed proxy
  ├── Zustand stores created (proof-store, ui-store, hint-store, etc.)
  └── React.createRoot(document.getElementById('root'))
```

Each worker runs in its own thread, and the interpreter (parser, type checker, evaluator, ProofManager) runs only there. The proof worker loads it with dynamic `import()`.

## Stage 1: React Tree Initial Render

```
<StrictMode>
  <App>
    <Providers>                   // ReactFlowProvider
      <AppContent>                // Main orchestration component
```

## Stage 2: AppContent Initialization

AppContent is the central coordinator:
- Holds `useProofSession()` hook (manages worker communication)
- Renders the top bar and the four columns: `SourceCodePanel`, `TacticPalette`, `ProofCanvas`, `DetailPanel`
- Registers the callback behind `triggerApplyTactic`, which canvas components call

## Stage 3: User Selects Example

1. User picks an example in the top bar, or edits the source
2. `example-store` updates its source (and, for an example, its default claim)
3. After a 500 ms pause, `proofWorker.scanFile(source)` lists the claims and theorems for `ProofPicker`, and `chooseClaim` picks one
4. If the choice is new, `useProofSession().startSession(sourceCode, claimName)` is called

Independently, `PieSourceEditor` sends the source to `diagnosticsWorker.checkSource` and marks the problems it returns.

## Stage 4: Start Proof Session

```
startSession(sourceCode, claimName)
  → proofWorker.startSession(sourceCode, claimName)     // Comlink RPC
  → Worker: parse source → build Context → ProofManager.startProof()
  → Returns StartSessionResponse { sessionId, proofTree, globalContext, claimType }
  → proof-store.syncFromWorker(proofTree, sessionId, claimName, theorems)
  → hint-store, goal-description-store and the selection are cleared: goal IDs repeat across proofs
  → proofWorker.closeSession(previous sessionId)
```

## Stage 5: syncFromWorker

The pure function `convertProofTreeToReactFlow(proofTree)` transforms the protocol's `ProofTree` into React Flow nodes and edges:

1. **Calculate tree layout** — each goal is centred above its subtree, and subgoals go from left to right in the order of the script. Goals are given the width the layout computed; heights are estimated. A position is the node's top centre
2. **Traverse tree** — For each `GoalNode`:
   - Create a `GoalNode` (React Flow node) with its status
   - If `appliedTactic` exists → create `TacticNode` + edges to children
   - If `completedBy` exists → create completing `TacticNode`
3. **Merge with existing state** — Preserve manual positions, lemma nodes, custom edges
4. **Auto-collapse** — Collapse the subtrees this step completed, unless it finished the proof

## Stage 6: React Flow Rendering

React Flow renders four custom node types:
- **GoalNode** — Shows goal type, context variables, status: open, current, in progress (a tactic reduced it to subgoals), proved, todo
- **TacticNode** — Shows the tactic as a script writes it
- **GhostTacticNode** — A hint, with an Accept button
- **LemmaNode** — Definition or theorem dragged from the library

Edges connect goals → tactics → subgoals in a tree layout.

## Stage 7: Drag & Drop Tactic

1. User drags a tactic from `TacticPalette` onto an open `GoalNode`, or clicks it to use the selected or current goal
2. `applyTacticToGoal` applies it, or sets `pendingTactic` in ui-store if it needs an argument; the goal then shows `TacticForm`
3. `TacticForm` calls `triggerApplyTactic(goalId, tacticType, params)`, and stays open if the tactic is rejected

A theorem from the library goes the same way through `applyTheoremToGoal`, as `exact`.

## Stage 8: triggerApplyTactic Callback

```
triggerApplyTactic(goalId, tacticType, params)
  → proofWorker.applyTactic(sessionId, goalId, tacticType, params)
  → Worker: create Tactic instance → ProofManager.applyTactic()
  → Returns ApplyTacticResponse { success, proofTree, error? }
  → If success: proof-store.syncFromWorker(proofTree, sessionId)
  → If error: show it on the goal and on the tactic node
```

## Stage 9: Wire Connection

Users can also apply tactics by connecting nodes via drag-wires:
- **Goal → Tactic** — `goal-to-tactic` edge
- **Tactic → Goal** — `tactic-to-goal` edge (subgoal)
- **Lemma → Tactic** — `lemma-to-tactic` edge; the lemma becomes the tactic's expression (`apply`, `exact`, `rewrite`, …)
- **Context var → Tactic** — `context-to-tactic` edge; the variable becomes the target of an elimination, or the expression
- **Goal ↔ Lemma** — `goal-to-lemma` or `lemma-to-goal` edge; tries `exact` with the lemma

## Stage 10: AI Hint Flow

```
User clicks "Hint" on a GoalNode
  → hint-store.requestHint(goalId, level)
  → proofWorker.getHint({ sessionId, goalId, currentLevel, apiKey?, generalLlmProxyUrl?, loraServerUrl?, loraApiKey? })
  → Worker tries backends in order:
      1. Tactic LLM (if loraServerUrl configured):
         → Build proof state text (Definitions + Local variables + Goal)
         → POST to the server → get predicted tactic string
         → Validate by parsing the tactic → cache per goal (cleared on new session)
      2. General LLM, DeepSeek (if apiKey or generalLlmProxyUrl configured):
         → Send the predicted tactic, if any, and the proof state
         → It returns a natural-language-first explanation at requested level
         → At "full" level, tactic parameters are derived from the predicted string
      3. Rule-based fallback (no API keys needed):
         → Pattern match on goal type → suggest tactic category/type
  → Returns HintResponse { level, tacticType?, parameters?, explanation, source }
  → hint-store creates ghost tactic node on canvas (badge names the source, e.g. "General LLM" or "Rule")
  → User clicks Accept → triggers applyTactic
```

Progressive levels: category → tactic → full (with params)

## Stage 10b: Goal Translation

```
User clicks the translate button on a GoalNode
  → fetchGoalDescription(goalId, goal, llm)
  → describeGoalBrowser(...) → General LLM (DeepSeek), directly or through the proxy
  → goal-description-store.setDescription(nodeId, text)
  → GoalNode toggles display: Pie syntax ↔ natural language
  → Cached per nodeId — subsequent clicks toggle without re-fetching
```

## Stage 11: Subtree Collapse

Completed subtrees auto-collapse to reduce visual clutter:
- `collapsedBranches: Set<string>` in proof-store tracks collapsed goal IDs
- `syncFromWorker` finds collapsible nodes (subtree complete + has descendants)
- Users can toggle collapse via goal node controls
- `expandAllBranches()` resets all collapse state

## Stage 12: Proof Script Generation

```
generateProofScript(proofTree, claimName)
  → Traverses tree depth-first
  → Emits (define-tactically claimName ...)
  → Multi-child nodes get (then ...) blocks
  → Uses AppliedTactic.displayString for tactic text
```

Available via `useGeneratedProofScript()` selector on proof-store. When a proof is finished, `insertProofScript` puts the script after its claim in the source, in place of an earlier proof.

---

## Data Flow Summary

```
 ┌──────────────┐     Comlink RPC      ┌──────────────────┐
 │   Frontend   │ ◄──────────────────► │   Proof Worker   │
 │  (React +    │                      │  (ProofManager)  │
 │   Zustand)   │                      └──────────────────┘
 └──────┬───────┘                              │
        │                                      │ protocol types
        │ syncFromWorker                       │ (ProofTree,
        │                                      │  AppliedTactic,
        ▼                                      │  TacticType)
 ┌──────────────┐                              │
 │  proof-store │ ◄────────────────────────────┘
 │  (nodes,     │
 │   edges)     │
 └──────┬───────┘
        │
        ▼
 ┌──────────────┐
 │  React Flow  │
 │  (canvas)    │
 └──────────────┘
```

## Core Design Decisions

1. **Worker isolation** — The interpreter runs in a Web Worker to keep the UI responsive. Outside the workers, the frontend imports only types and constants from `@pie/protocol` and the LLM client code in `@pie/solver`.

2. **Protocol-first** — All worker↔frontend communication uses serializable types from `@pie/protocol`. The frontend never touches `Value`, `Core`, or `Context` objects.

3. **Worker is truth** — The proof-store doesn't compute proof correctness. It trusts `isComplete`, `isSubtreeComplete`, and `AppliedTactic` from the worker. The next `syncFromWorker()` call always re-establishes truth.

4. **Structured tactics** — `AppliedTactic` carries `tacticType`, `params`, and `displayString`, eliminating the need for fragile string parsing in the frontend.

5. **Immer for immutability** — All Zustand stores use Immer middleware for safe, mutable-style updates to deeply nested state.
