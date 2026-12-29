# Instructions for AI agents

## Commands

Use the scripts in `package.json`. The repository uses Yarn (no lockfile is committed) and Node 24 (`.node-version`).

* Build: `yarn build` (Rollup; the output in `dist/` is what Source Academy loads).
* Type check: `npx tsc --noEmit` (the interpreter and the parser; the language server and the playground have their own configs).
* Test: `yarn test` (Jest, about 2,900 tests, about a minute).
* Lint: `yarn lint` (ESLint over `src/`) reports no errors; keep it that way. Warnings remain. `yarn lint:fix` fixes only the fixable ones.
* The playground is in `web-react/` with its own `package.json` (no lockfile is committed): `npm install`, `npm run build` (type check and Vite build), `npm test` (Vitest), `npm run lint` (no errors; warnings remain).
* The language server in `src/language-server` runs in the Node of VS Code, not Node 24; its `@types/node` follows the oldest supported VS Code (see the README).
* The AI proxy is in `proxy/`: `npx tsc -p proxy` checks its types; its tests run with the root suite.
* CI (`ci.yml`) runs the type checks, the lint, the tests and both builds on every pull request. `publish.yml` publishes to npm; `deploy-github-pages.yml` deploys the evaluator bundle and the playground.

## Comments

* Write no comment by default. Add one only to say why: a constraint, a non-obvious decision, a workaround, an invariant, or a trap.
* Never say what the code already says. Never tell history: no issue or pull request numbers (a TODO is the exception, below), review findings, "used to" or "previously". That belongs in the commit message and the pull request.
* No commented-out code. Delete it; git remembers.
* A TODO links an issue: `TODO(#123): ...`. This is the one place for an issue number in a comment, because the link is what keeps the TODO from rotting.
* When you change or delete code, fix or delete the comments about it.
* Generated, never hand-edited: `dist/` and `web-react/dist/` (build output, not committed)
* To clean up existing comments, follow the guide <https://docs.sourceacademy.org/developer/comment-cleanup> (source: `app/developer/comment-cleanup.md` in the `docs` repository).
