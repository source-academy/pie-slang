import type { GoalNode as ProtoGoalNode, ProofTree } from '@pie/protocol';

const OPEN_BRANCH = '; TODO: complete this branch';
const NO_TACTICS = '; No tactics applied yet';

/**
 * The `define-tactically` form for the tactics applied so far, laid out the
 * way Lisp code is usually written: closing parentheses stay on the last line
 * of what they close.
 */
export function generateProofScript(
  proofTree: ProofTree,
  claimName: string
): string {
  const tactics = tacticLines(proofTree.root, '   ');
  const body = tactics.length > 0 ? tactics : [`   ${NO_TACTICS}`];
  body[0] = `  (${body[0].trimStart()}`;
  return [`(define-tactically ${claimName}`, ...close(body, '))', '  ')].join('\n');
}

/** A comment would swallow parentheses put after it, so those go on a line of their own. */
function close(lines: string[], parens: string, indent: string): string[] {
  const last = lines[lines.length - 1];
  if (last.trimStart().startsWith(';')) return [...lines, `${indent}${parens}`];
  return [...lines.slice(0, -1), `${last}${parens}`];
}

/** The interpreter prints a tactic without its outer parentheses. */
function wrapTactic(tactic: string): string {
  const trimmed = tactic.trim();
  if (trimmed.startsWith('(') && trimmed.endsWith(')')) {
    return trimmed;
  }
  return `(${trimmed})`;
}

function tacticLines(node: ProtoGoalNode, indent: string): string[] {
  if (node.completedBy && node.children.length === 0) {
    return [`${indent}${wrapTactic(node.completedBy.displayString)}`];
  }
  if (!node.appliedTactic || node.children.length === 0) {
    return [];
  }

  const applied = `${indent}${wrapTactic(node.appliedTactic.displayString)}`;
  if (node.children.length === 1) {
    return [applied, ...tacticLines(node.children[0], indent)];
  }

  // A tactic that leaves several goals takes one (then ...) block per goal.
  const inner = `${indent}  `;
  const branches = node.children.flatMap((child) => {
    const lines = tacticLines(child, inner);
    return close(
      [`${indent}(then`, ...(lines.length > 0 ? lines : [`${inner}${OPEN_BRANCH}`])],
      ')',
      indent,
    );
  });
  return [applied, ...branches];
}
