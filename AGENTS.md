# Instructions for AI agents

## Commands

Use the scripts in `package.json`. The repository uses Yarn (no lockfile is committed) and Node 24 (`.node-version`).

* Build: `yarn build` (Rollup; the output in `dist/` is what Source Academy loads).
* Test: `yarn test` (Jest). **It fails today**: the test files do not compile because `@types/jest` is missing (`Cannot find name 'describe'`). Do not rely on it as a check until that is fixed, and do not fix it in an unrelated change.
* Lint: `yarn lint` (ESLint over `src/`) reports about 95 errors today; do not add new ones. `yarn lint:fix` fixes only the fixable ones.
* The language server in `src/language-server` runs in the Node of VS Code, not Node 24; its `@types/node` follows the oldest supported VS Code (see the README).
* CI publishes to npm (`publish.yml`) and deploys the web playground (`deploy-github-pages.yml`); neither runs the tests or the lint.

## Comments

* Write no comment by default. Add one only to say why: a constraint, a non-obvious decision, a workaround, an invariant, or a trap.
* Never say what the code already says. Never tell history: no issue or pull request numbers (a TODO is the exception, below), review findings, "used to" or "previously". That belongs in the commit message and the pull request.
* No commented-out code. Delete it; git remembers.
* A TODO links an issue: `TODO(#123): ...`. This is the one place for an issue number in a comment, because the link is what keeps the TODO from rotting.
* When you change or delete code, fix or delete the comments about it.
* Generated, never hand-edited: `dist/` (build output, not committed)
* To clean up existing comments, follow the guide <https://docs.sourceacademy.org/developer/comment-cleanup> (source: `app/developer/comment-cleanup.md` in the `docs` repository).
