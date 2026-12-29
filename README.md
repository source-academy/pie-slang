# pie-slang

Documentation: <https://docs.sourceacademy.org>.

Implementation of Pie, following [The Little Typer](https://mitpress.mit.edu/9780262536431/the-little-typer/)

## Our Online Playground

We have an [online playground](https://source-academy.github.io/pie-slang/) for you to play with Pie.
It is a proof editor: choose a claim, drag tactics onto its goals, and watch the proof tree grow until every goal is closed. The source is checked as you type, and a finished proof is written back into it as a `define-tactically` script. Optional AI hints suggest the next tactic and explain it.

To run it locally (Node 24):

```bash
cd web-react
npm install
npm run dev
```

This opens <http://localhost:3000/pie-slang/pie-playground/>.

- [SETUP.md](SETUP.md): the AI models and keys behind the hints.
- [web-react/ARCHITECTURE.md](web-react/ARCHITECTURE.md): how the playground is built.
- [proxy/](proxy/README.md): the Cloudflare Worker that keeps the API keys of the public site.

## Our Language Server

We have published the Pie language server as a VSCode extension, named [pie-lsp](https://marketplace.visualstudio.com/items?itemName=DaoxinLi.pie-lsp&ssr=false#review-details)

## Running the Tests

The Pie interpreter needs Node 24 (the version in `.node-version`; see the [Node.js version](https://docs.sourceacademy.org/developer/node-version) page). No other tools are needed: npm comes with Node.
The language server (`src/language-server`) runs in the Node that VS Code brings, so its `@types/node` follows the oldest VS Code that its `engines.vscode` allows (VS Code 1.103 runs Node 22), not Node 24.

```bash
git clone https://github.com/source-academy/pie-slang.git
cd pie-slang
npm install
npm test
```

`npm test` runs the full Jest suite, about 2,900 tests, covering the
interpreter (parser, type checker, evaluator), tactics, named holes, and
user-defined inductive types. All tests should pass; the run takes about a
minute.

To build the distributable bundle (output in `./dist`):

```bash
npm run build
```

To try a simple Pie program without installing anything, use the
[online playground](https://source-academy.github.io/pie-slang/):

```scheme
(claim identity (-> Nat Nat))
(define identity (λ (n) n))
```

For more about the project, see our wiki pages. To learn the language itself,
read The Little Typer; the wiki also contains a brief overview.

## Tactic Predictor: Theorems, Fine-Tuning, and Evaluation

The tactic predictor is fine-tuned on proofs written in Pie:

- **Theorem corpus.** The hand-written theorems and their tactic proofs live under
  `src/pie-interpreter/__tests__/tactics-math-tactic/` and
  `src/pie-interpreter/__tests__/tactics-math-complex/`.
- **Datasets.** `training/` holds the extracted training data
  (`training-data-clean.jsonl`, `training-data-lora-*.jsonl`) and the held-out
  test set (`test-proofs.jsonl`, 157 theorems / 706 steps).
- **Fine-tuning and evaluation.** `training/train.py` fine-tunes a LoRA adapter over
  a public base model; `training/eval-holdout.ts` and `training/evaluate_offline.py`
  reproduce the held-out evaluation (see `training/HOLDOUT_EVAL.md`). A
  `training/Dockerfile` rebuilds the inference image.

The fine-tuned LoRA adapter is large and is not stored in this repository; it is
distributed separately.
