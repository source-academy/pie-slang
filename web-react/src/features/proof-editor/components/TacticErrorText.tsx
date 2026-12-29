import type { ErrorDetail } from '../store/types';

/** Why a tactic was rejected, as the goal, the tactic and the details show it. */
export function TacticErrorText({ error }: { error: ErrorDetail }) {
  switch (error.kind) {
    case 'type-mismatch':
      return (
        <dl className="pe-mismatch">
          <dt>expected</dt>
          <dd>{error.expected}</dd>
          <dt>got</dt>
          <dd>{error.got}</dd>
        </dl>
      );
    case 'pi-type-hint':
      return (
        <p>
          <code>{error.lemmaName}</code> takes {error.paramCount} argument{error.paramCount === 1 ? '' : 's'}. Write{' '}
          <code>({error.lemmaName} …)</code> with {error.paramCount === 1 ? 'it' : 'them'} filled in.
        </p>
      );
    case 'generic':
      return <p>{error.message}</p>;
  }
}
