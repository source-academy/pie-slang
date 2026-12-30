# pie-slang

Documentation: <https://docs.sourceacademy.org>.

Implementation of Pie, following [The Little Typer](https://mitpress.mit.edu/9780262536431/the-little-typer/)

## Our Online Playground

We have a [online playground](https://source-academy.github.io/pie-slang/) for you to play with Pie.
It is still under construction, especially for the language server part, so it might be buggy.

## Our Language Server

We have published the Pie language server as a VSCode extension, named [pie-lsp](https://marketplace.visualstudio.com/items?itemName=DaoxinLi.pie-lsp&ssr=false#review-details)

## Getting Started

The Pie interpreter needs Node 24 (the version in `.node-version`; see the [Node.js version](https://docs.sourceacademy.org/developer/node-version) page).
The language server (`src/language-server`) runs in the Node that VS Code brings, so its `@types/node` follows the oldest VS Code that its `engines.vscode` allows (VS Code 1.103 runs Node 22), not Node 24.

To get started with the Pie interpreter:

1. Clone the repository:

   ```bash
   git clone https://github.com/source-academy/pie-slang.git
   cd pie-slang
   ```

2. Install dependencies:

   ```bash
   yarn install
   ```

3. Build the project:

   ```bash
   yarn build
   ```

4. Use conductor: find dist files in `./dist` folder.

5. Try a simple Pie program on Source Academy, or the local web interface:
   ```scheme
   (claim identity (-> Nat Nat))
   (define identity (λ (n) n))
   ```
   To learn more about the language, read the book The Little Typer, the [overview](docs/pie_language/overview.md) or the [specification](docs/pie_language/pie_language_spec.md). How the implementation works is described in [docs/architecture.md](docs/architecture.md).

## Running the Frontend Locally

Once you have built the project, you can run the frontend locally:

1. Install the `Live Server` extension in VSCode.
2. Navigate to the web dir
3. Right click on `index.html` and select `Open with Live Server`.

Caveat: Opening the html file directly in the browser gives rise to cors errors and the editor will not be loaded.
