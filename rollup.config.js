import commonjs from "@rollup/plugin-commonjs";
import nodeResolve from "@rollup/plugin-node-resolve";
import terser from "@rollup/plugin-terser";
import typescript from '@rollup/plugin-typescript';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

// Plugin to stub out Node.js built-in modules for browser bundles
function stubNodeBuiltins() {
  const stubs = {
    'fs': 'export default {}',
    'path': 'export default {}',
    'fs/promises': 'export default {}',
    'process': 'export default { argv: [] }',
    'escodegen': 'export default {}',
    'dotenv': 'export const config = () => ({ parsed: {} }); export default { config };',
    'dotenv/config': 'export const config = () => ({ parsed: {} }); export default config;',
    'util': 'export function inspect() { return ""; } export default { inspect };'
  };

  return {
    name: 'stub-node-builtins',
    resolveId(source) {
      if (stubs[source]) {
        return source;
      }
      return null;
    },
    load(id) {
      if (stubs[id]) {
        return stubs[id];
      }
      return null;
    }
  };
}

// The solver calls an AI service with Node modules; the bundles that run in a browser take a stub.
function browserTodoSolver() {
  const dirname = path.dirname(fileURLToPath(import.meta.url));
  const browserTodoSolverPath = path.resolve(dirname, 'src/pie-interpreter/solver/todo-solver.browser.ts');
  const browserTodoSolverSpecifiers = new Set([
    './todo-solver',
    '../solver/todo-solver',
    '../../solver/todo-solver',
  ]);
  return {
    name: 'browser-todo-solver',
    resolveId(source) {
      return browserTodoSolverSpecifiers.has(source) ? browserTodoSolverPath : null;
    }
  };
}

// The React playground in web-react/ has its own Vite build.
export default [
  {
    input: 'src/pie-interpreter/index.ts',
    output: {
      file: 'dist/index.js',
      format: 'iife',
      sourcemap: true
    },
    plugins: [browserTodoSolver(), stubNodeBuiltins(), typescript(), nodeResolve(), commonjs(), terser()]
  }
];
