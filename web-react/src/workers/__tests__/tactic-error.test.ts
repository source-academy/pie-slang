import { describe, expect, it } from "vitest";
import { readableTacticError } from "../tactic-error";

describe("readableTacticError", () => {
  it.each([
    ["Unknown variable foo at same:1:1", "Unknown variable foo"],
    ["Syntax error at (1:12)\n(apply (foo)\nUnexpected EOF", "Syntax error: Unexpected EOF"],
    ["Syntax error at (1:3)\n(a))\n   ^\nUnexpected ')'", "Syntax error: Unexpected ')'"],
    ["Syntax error at (1:3)\n(a))\n  ^", "Syntax error"],
    ["Unexpected EOF (1:4)", "Unexpected EOF"],
    ["Expected Nat but got (add1 n)", "Expected Nat but got (add1 n)"],
  ])("%j", (message, expected) => {
    expect(readableTacticError(message)).toBe(expected);
  });
});
