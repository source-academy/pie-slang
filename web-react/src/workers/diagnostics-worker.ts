import * as Comlink from 'comlink';
import { diagnosticsWorkerAPI } from './diagnostics';

Comlink.expose(diagnosticsWorkerAPI);
