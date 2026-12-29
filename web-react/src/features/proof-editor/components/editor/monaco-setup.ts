import * as monaco from 'monaco-editor';
import EditorWorker from 'monaco-editor/editor/editor.worker.js?worker';
import { loader } from '@monaco-editor/react';

// The React wrapper otherwise downloads Monaco from a CDN at run time, which
// fails offline and ties the editor's version to someone else's server.
self.MonacoEnvironment = { getWorker: () => new EditorWorker() };
loader.config({ monaco });
