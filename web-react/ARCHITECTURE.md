# Frontend Architecture

The Pie proof editor frontend is a React + Vite application that provides a visual, graph-based interface for constructing proofs in Pie's tactic system.

## Tech Stack

- **React 18** + **TypeScript** — UI framework
- **@xyflow/react (React Flow) v12** — Graph-based canvas for proof tree visualization
- **Zustand 5** + **Immer** — State management (6 stores)
- **Monaco** (`@monaco-editor/react`) — Source editor
- **Comlink** — Web Worker RPC (interpreter runs off-main-thread)
- **Vite 6** — Build tool with custom alias plugin for `@pie/*` imports
- **Vitest** — Test runner (extends Vite config)

## Layout

`App.tsx` renders a top bar and four columns:

| Column | Component | Content |
|--------|-----------|---------|
| Source | `SourceCodePanel` | Monaco editor (`PieSourceEditor`), claim picker (`ProofPicker`), list of problems, the proof script. Collapsible. |
| Tactics | `TacticPalette` | Tactics to drag onto a goal, or to click for the selected or current goal |
| Canvas | `ProofCanvas` | The proof tree |
| Details | `DetailPanel` | The selected goal or tactic, and the library of definitions and theorems |

Below 1100 px the source, and below 900 px also the details, open over the canvas from a thin column at the side.

The top bar has the example menu and **AI hints**, which opens `AISettingsPanel` in a dialog. The state of the current proof is above the canvas.

The look comes from the `--pe-*` variables and `pe-*` classes in `shared/styles/globals.css`. Colour marks status only.

After each edit the source is scanned for claims, and `chooseClaim` picks the one to prove: the current one, else the example's default, else the first open one. While the source does not parse, the last result and the proof in progress stay.

The examples are in `data/examples.ts`. The **+ Prelude** button inserts the common definitions of `data/prelude.ts` (`+`, `*`, `double`) that the source does not declare yet.

## Store Architecture

All stores are in `src/features/proof-editor/store/`:

| Store | Responsibility |
|-------|---------------|
| **proof-store** | Proof canvas state: React Flow nodes/edges, positions, branch collapse. The single source of truth for what's displayed on canvas. |
| **hint-store** | Progressive hint system: manages hint requests, ghost tactic nodes, hint level progression (category → tactic → full). |
| **metadata-store** | The definitions and theorems the last scan found in the source, for the library. |
| **ui-store** | The selected node, the tactic that waits for its argument, and whether something is being dragged. |
| **goal-description-store** | Cached AI-generated goal descriptions with loading/error states per goal ID. |
| **example-store** | Selected example proof data (source code, claim name) for the proof picker. |

### Data Flow: Worker → Store → Canvas

```
User applies tactic
  → useProofSession.applyTactic()
  → Comlink RPC to proof-worker.ts
  → ProofManager.applyTactic() (interpreter)
  → Returns ProofTree (protocol types)
  → proof-store.syncFromWorker()
  → convertProofTreeToReactFlow() (pure transform)
  → React Flow renders nodes/edges
```

Goal IDs repeat across proofs. State keyed by goal ID (hints, translations, positions) is therefore cleared when a session starts, and an answer that arrives after its session was replaced is dropped.

Key principle: **the worker is the source of truth** for proof state. The frontend never mutates proof logic — it only transforms worker output into visual representation.

## Worker Bridge

The interpreter runs in two Web Workers exposed via Comlink. `src/workers/proof-worker.ts` holds the proof sessions:

- **`startSession(sourceCode, claimName)`** — Parse source, build context, initialize ProofManager
- **`applyTactic(sessionId, goalId, tacticType, params)`** — Apply tactic, return updated ProofTree
- **`getHint(request)`** — Generate progressive hint (Tactic LLM → General LLM → rules)
- **`scanFile(sourceCode)`** — Scan for claims, theorems, definitions. Rejects a source that does not parse

The worker dynamically imports `@pie/*` modules to keep the main thread free. Session state is stored in a `Map<string, ProofSession>` inside the worker.

`src/workers/diagnostics-worker.ts` serves the editor and keeps no state; its logic is in `diagnostics.ts`:

- **`checkSource(sourceCode)`** — Check every declaration and return the problems with their 1-based ranges. `PieSourceEditor` calls it after a pause in typing.
- **`getCompletions(sourceCode, line, column)`** — Keywords, tactics and the names the source declares

## Protocol Contract

All communication between worker and frontend uses types from `@pie/protocol` (`src/pie-interpreter/protocol.ts`). Key types:

- **`ProofTree`** — Complete proof tree with `GoalNode` hierarchy
- **`AppliedTactic`** — Structured tactic info (`tacticType`, `params`, `displayString`)
- **`TacticType`** — Union of all supported tactic identifiers
- **`TACTIC_REQUIREMENTS`** — Which parameters each tactic requires

Frontend code **must not** import interpreter internals (`@pie/evaluator/*`, `@pie/types/value`, etc.). This is enforced by ESLint rules and architecture tests.

## Hint System

The hint system provides progressive assistance:

1. **Category hint** — "Try an elimination tactic" (cheapest)
2. **Tactic hint** — "Try elim-Nat" (reveals specific tactic)
3. **Full hint** — "elim-Nat n" with parameters (most specific)

Implementation:
- `useHintSystem` hook manages the hint lifecycle
- `hint-store` tracks current hint level, ghost nodes, and loading state per goal
- A hint is a dashed node below its goal
- Three backends, tried in order:
  1. **Tactic LLM** — A fine-tuned Qwen2.5-Coder-7B predicts tactics from the proof state. Served by `training/serve.py`, a Runpod endpoint, or the proxy in `proxy/`. Predictions are validated by parsing the tactic string. Cached per goal, cleared on new session.
  2. **General LLM (DeepSeek)** — Explains a validated prediction in plain language at the requested hint level. The proof state (definitions, local variables, goal) is in the prompt, so it can say why specific arguments are used. Without a prediction, it suggests the tactic too.
  3. **Rule-based fallback** — Pattern matching on goal type when no AI backends are available.
- AI Settings panel (`AISettingsPanel`) configures the Tactic LLM server, with a health check, and the General LLM key.

## Goal Translation

GoalNode has a button, shown when a General LLM is configured, that translates the Pie goal type into plain English with the General LLM (DeepSeek):

- `describeGoalBrowser` sends the goal type and its context with few-shot examples
- Translations are cached in `goal-description-store` keyed by goal node ID
- The same button switches between Pie syntax and natural language display on the node
- Each subgoal gets its own translation with its specific free variables in scope

## React Flow Node Types

Four custom node types registered with React Flow:

- **GoalNode** — Proof obligation with type, context, status, hint button, and the form for a tactic's argument
- **TacticNode** — A tactic, applied or still loose on the canvas
- **GhostTacticNode** — A hint, with buttons to accept it or see more
- **LemmaNode** — A theorem to connect to a goal or a tactic

## Testing

```bash
cd web-react && npx vitest run     # Run all frontend tests
```

Test categories:
- **Unit tests** — Pure functions: tree conversion and layout, script generation, claim choice, diagnostics
- **Content tests** — Every example and the prelude type check
- **Store tests** — Zustand store behavior (sync, positions, branch collapse)
- **Worker and session tests** — `proof-worker.ts` called directly, and `useProofSession` with a mocked worker
- **Architecture tests** — Enforce no banned imports, tactic list completeness

## Directory Structure

```
web-react/src/
├── app/                    # App shell
├── features/
│   └── proof-editor/
│       ├── components/     # React components (canvas, nodes, panels)
│       │   ├── editor/     # PieSourceEditor (Monaco)
│       │   ├── nodes/      # GoalNode, TacticNode, GhostTacticNode, LemmaNode
│       │   └── panels/     # SourceCodePanel, TacticPalette, DetailPanel, AISettingsPanel
│       ├── data/           # Tactic catalog, examples, prelude
│       ├── hooks/          # useProofSession, useHintSystem
│       ├── lib/            # Goal translation
│       ├── store/          # Zustand stores
│       └── utils/          # Pure transforms (convert-proof-tree, generate-proof-script, insert-proof-script, choose-claim) and actions on a goal (apply-to-goal)
├── shared/                 # Dialog, worker client, design tokens
└── workers/                # Web Workers (proof, diagnostics)
```
