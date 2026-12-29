/**
 * The error of a tactic as shown to the user, without the location in it: a
 * tactic's arguments are typed into the canvas, so a location points into a
 * string built here, not into the source.
 */
export function readableTacticError(message: string): string {
  if (/^Syntax error at \(\d+:\d+\)\n/.test(message)) {
    // The parser quotes the line and points into it with a caret before the reason, if it gives one.
    const reason = message.split("\n").at(-1)!.trim();
    return reason === "^" ? "Syntax error" : `Syntax error: ${reason}`;
  }
  return message
    .replace(/\s+at \S+:\d+:\d+\s*$/, "")
    .replace(/^(Unexpected (?:EOF|character .*)) \(\d+:\d+\)$/s, "$1");
}
