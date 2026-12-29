import { ReactFlowProvider } from '@xyflow/react';
import type { ReactNode } from 'react';

interface ProvidersProps {
  children: ReactNode;
}

export function Providers({ children }: ProvidersProps) {
  return <ReactFlowProvider>{children}</ReactFlowProvider>;
}
