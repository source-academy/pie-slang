import { evaluatePie } from '../main';
import { Parser, schemeParse } from '../parser/parser';
import { TACTIC_REQUIREMENTS } from '../protocol';
import { todoQueue } from '../solver/todo-solver';

function errorOf(run: () => unknown): string {
  try {
    run();
  } catch (error) {
    return (error as Error).message;
  }
  throw new Error('No error was raised');
}

const parseTactic = (source: string) => Parser.parseToTactics(schemeParse(source)[0]);

describe('error messages show Pie syntax, not internal values', () => {
  const internals = /CLOS|Neutral|N-|=>|\[object/;

  it.each(['(go-Left)', '(go-Right)', '(symm)', '(trans 0)', '(split-Pair)', '(exists 0 e)'])(
    '%s on the step case of elim-Nat', (tactic) => {
      const message = errorOf(() => evaluatePie(`
        (claim p (Pi ((n Nat)) (= Nat n n)))
        (define-tactically p ((intro n) (elim-Nat n) (then (exact (same 0))) (then ${tactic})))`));
      expect(message).toContain('(Π (n-1 Nat)');
      expect(message).not.toMatch(internals);
    });

  it.each([
    ['(claim p (Pi ((n Nat)) (= Nat n 0))) (define-tactically p ((intro n) (exact (same zero))))',
      'The terms n and 0 are not the same Nat.'],
    ['(claim f (-> Nat Nat)) (define f (lambda (x) x)) (claim g Nat) (define g (car f))',
      'car requires a Pair type, but was used as a: (Π (x Nat) Nat).'],
    ['(claim f (-> Nat Nat)) (define f (lambda (x) x)) (claim g Nat) (define g (cdr f))',
      'cdr requires a Pair type, but was used as a: (Π (x Nat) Nat).'],
    ['(claim f (-> Nat Nat)) (define f (lambda (x) x)) (claim g Nat) (define g (trans f f))',
      'Expected =, got (Π (x Nat) Nat) and (Π (x Nat) Nat).'],
  ])('%s', (source, expected) => {
    const message = errorOf(() => evaluatePie(source)).replace(/\s+/g, ' ');
    expect(message).toContain(expected);
    expect(message).not.toMatch(internals);
  });

  it('puts the location after the message', () => {
    expect(errorOf(() => evaluatePie('(check-same Nat 0 1)'))).toMatch(/^The terms 0 and 1 are not the same Nat\. at \S+:\d+:\d+$/);
  });

  it('names the cause when define-tactically has no open claim', () => {
    expect(errorOf(() => evaluatePie('(define-tactically zz ((exact 0)))'))).toContain('No claim: zz');
    expect(errorOf(() => evaluatePie('(claim zz Nat) (define zz 0) (define-tactically zz ((exact 0)))')))
      .toContain('The name "zz" is already defined.');
  });
});

describe('parsing tactics', () => {
  it.each([
    ['(exact)', "Tactic 'exact' requires an expression as argument 1"],
    ['(exists)', "Tactic 'exists' requires an expression as argument 1"],
    ['(apply)', "Tactic 'apply' requires an expression as argument 1"],
    ['(trans)', "Tactic 'trans' requires an expression as argument 1"],
    ['(cong p)', "Tactic 'cong' requires an expression as argument 2"],
    ['(rewrite)', "Tactic 'rewrite' requires an expression as argument 1"],
    ['(elim-Vec v m)', "Tactic 'elim-Vec' requires an expression as argument 3"],
    ['(elim-Nat)', "Tactic 'elim-Nat' requires a variable name as argument 1"],
    ['(intro (f x))', "Tactic 'intro' requires a variable name as argument 1"],
    ['(toString 3)', "Unexpected tactic: 'toString'. Valid tactics: intro,"],
  ])('%s is rejected', (source, message) => {
    expect(errorOf(() => parseTactic(source))).toContain(message);
  });

  it('rejects a tactic without parentheses', () => {
    expect(errorOf(() => evaluatePie('(claim p Nat) (define-tactically p (intro))')))
      .toContain('Expected a tactic in parentheses, e.g. (intro n)');
  });

  it.each([
    '(intro)', '(intro n)', '(exact (same 0))', '(exists 0)', '(exists 0 k)',
    '(elim-Nat n)', '(elim-List xs)', '(elim-List xs (lambda (l) Nat))',
    '(elim-Vec v)', '(elim-Vec v (lambda (k es) Nat) (add1 n))',
    '(elim-Equal p)', '(elim-Equal p (lambda (to q) Nat))',
    '(elim-Either e)', '(elim-Either e (lambda (x) Nat))',
    '(elim-Absurd a)', '(elim-Absurd a Nat)',
    '(go-Left)', '(go-Right)', '(split-Pair)', '(symm)',
    '(apply f)', '(trans n)', '(trans p q)', '(cong p f)', '(rewrite p)', '(rewrite p (lambda (x) Nat))',
    '(then (intro n) (exact n))',
  ])('%s prints as a script that parses to the same tactic', (source) => {
    const printed = parseTactic(source).toString();
    const reparsed = parseTactic(`(${printed})`);
    expect(reparsed.constructor).toBe(parseTactic(source).constructor);
    expect(reparsed.toString()).toBe(printed);
  });

  // The exported script of a proof is built from these printed terms.
  it.each([
    '(lambda (x y) (f x y))', '(Pi ((n Nat) (m Nat)) (= Nat n m))', '(Sigma ((n Nat)) (Vec Nat n))',
    '(-> Nat Nat Nat)', "(cons 'a sole)", '(which-Nat n 0 f)', '(iter-Nat n 0 f)', '(rec-Nat n 0 f)', '(ind-Nat n m b s)',
    '(rec-List xs 0 f)', '(ind-List xs m b s)', '(ind-Vec 2 v m b s)', '(ind-Either e m l r)', '(ind-Absurd a Nat)',
    '(ind-= p m b)', '(replace p m b)', '(the (List Atom) nil)', '(vec:: zero vecnil)', 'TODO',
  ])('the expression %s prints as an expression that parses back', (source) => {
    const expression = Parser.parsePie(source);
    const reparsed = Parser.parsePie(expression.prettyPrint());
    expect(reparsed.constructor).toBe(expression.constructor);
    expect(reparsed.prettyPrint()).toBe(expression.prettyPrint());
  });

  it.each([
    ['elimNat', 'elim-Nat'], ['elimList', 'elim-List'], ['elimVec', 'elim-Vec'],
    ['elimEither', 'elim-Either'], ['elimEqual', 'elim-Equal'], ['elimAbsurd', 'elim-Absurd'],
  ] as const)('%s parses with exactly the parameters the protocol declares', (type, name) => {
    const { variableName, expression } = TACTIC_REQUIREMENTS[type];
    const args = [variableName && 'x', expression && '(f x)'].filter(Boolean).join(' ');
    expect(parseTactic(`(${name} ${args})`).tacticType).toBe(type);
  });
});

it('an evaluation does not keep the TODOs of the previous one', () => {
  for (let i = 0; i < 3; i++) evaluatePie('(claim n Nat) (define n TODO)');
  expect(todoQueue).toHaveLength(1);
});
