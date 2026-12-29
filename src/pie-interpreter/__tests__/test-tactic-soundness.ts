import { evaluatePie } from '../main';

/** The error of a program that must be rejected. */
function rejection(source: string): string {
  try {
    evaluatePie(source);
  } catch (error) {
    return (error as Error).message.replace(/\s+/g, ' ');
  }
  throw new Error('The program was accepted');
}

describe('a tactic cannot prove a goal other than the current one', () => {
  it('apply checks the result type of the function', () => {
    const message = rejection(`
      (claim f (-> Nat (= Nat 0 0)))
      (define f (lambda (x) (same 0)))
      (claim bad (= Nat 0 1))
      (define-tactically bad ((apply f) (exact 0)))`);
    expect(message).toContain('Function result type (= Nat 0 0) does not match goal type (= Nat 0 1)');
  });

  it.each([
    ['elim-List', '(-> (List Nat) (= Nat 0 1))',
      '(elim-List x (lambda (l) Nat)) (then (exact 0)) (then (exact (lambda (a b c) 0)))'],
    ['elim-Vec', '(-> (Vec Nat 2) (= Nat 0 1))',
      '(elim-Vec x (lambda (k v) Nat) 2) (then (exact 0)) (then (exact (lambda (k a b c) 0)))'],
    ['elim-Either', '(-> (Either Nat Nat) (= Nat 0 1))',
      '(elim-Either x (lambda (e) Nat)) (then (exact (lambda (l) 0))) (then (exact (lambda (r) 0)))'],
    ['elim-Equal', '(-> (= Nat 0 0) (= Nat 0 1))',
      '(elim-Equal x (lambda (to p) Nat)) (exact 0)'],
    ['rewrite', '(-> (= Nat 0 0) (= Nat 0 1))',
      '(rewrite x (lambda (a) Nat)) (exact 0)'],
  ])('%s checks the given motive against the goal', (_name, type, tactics) => {
    const message = rejection(`(claim bad ${type}) (define-tactically bad ((intro x) ${tactics}))`);
    expect(message).toContain('The motive does not match the goal: it gives Nat, but the goal is (= Nat 0 1)');
  });

  it('elim-Vec checks the given length', () => {
    const message = rejection(`
      (claim bad (-> (Vec Nat 2) Nat))
      (define-tactically bad ((intro v) (elim-Vec v (lambda (k v) Nat) 7) (then (exact 0)) (then (exact (lambda (k a b c) 0)))))`);
    expect(message).toContain('The terms 7 and 2 are not the same Nat.');
  });

  it('intro and exists reject a name that is in use', () => {
    expect(rejection(`
      (claim bad (Pi ((n Nat) (m Nat)) (= Nat n m)))
      (define-tactically bad ((intro k) (intro k) (exact (same k))))`)).toContain('The name k is already in use');
    expect(rejection(`
      (claim bad (Pi ((n Nat)) (Sigma ((m Nat)) (= Nat n m))))
      (define-tactically bad ((intro k) (exists 0 k) (exact (same k))))`)).toContain('The name k is already in use');
  });
});

it('a name refers to its innermost binder', () => {
  expect(evaluatePie(`
    (claim second (-> Nat Nat Nat))
    (define second (lambda (x x) x))
    (check-same Nat (second 0 1) 1)
    (claim p (Pi ((n Nat) (n Nat)) (= Nat n n)))
    (define p (lambda (a b) (same b)))`)).toContain('second = ');
});

describe('names that are left out', () => {
  it('intro picks a name that is not in use', () => {
    expect(rejection(`
      (claim bad (Pi ((n Nat)) (Pi ((n Nat)) (= Nat n 0))))
      (define-tactically bad ((intro) (intro) (exact 0)))`)).toContain('(= Nat n₁ 0)');
  });

  it('exists works without a name', () => {
    expect(evaluatePie(`
      (claim a (Sigma ((n Nat)) (= Nat n 3)))
      (define-tactically a ((exists 3) (exact (same 3))))`)).toContain('a = ');
  });

  it('the name given to exists can be used in the rest of the proof', () => {
    expect(evaluatePie(`
      (claim a (Sigma ((n Nat)) (= Nat n 3)))
      (define-tactically a ((exists 3 k) (exact (same k))))
      (check-same (Sigma ((n Nat)) (= Nat n 3)) a (cons 3 (same 3)))`)).toContain('a = ');
  });
});

describe('generated motives for indexed types', () => {
  it('elim-Vec needs only the target when the length is a variable', () => {
    expect(evaluatePie(`
      (claim len (Pi ((n Nat)) (-> (Vec Atom n) Nat)))
      (define-tactically len ((intro n) (intro v) (elim-Vec v)
        (then (exact 0)) (then (exact (lambda (k e es ih) (add1 ih))))))
      (check-same Nat (len 1 (vec:: 'a vecnil)) 1)`)).toContain('len = ');
  });

  it('elim-Equal needs only the target when the right side is a variable', () => {
    expect(evaluatePie(`
      (claim sym (Pi ((a Nat) (b Nat)) (-> (= Nat a b) (= Nat b a))))
      (define-tactically sym ((intro a) (intro b) (intro p) (elim-Equal p) (exact (same a))))`)).toContain('sym = ');
  });

  it('asks for the motive when the index is not a variable', () => {
    expect(rejection(`
      (claim f (-> (Vec Nat 2) Nat))
      (define-tactically f ((intro v) (elim-Vec v)))`)).toContain('Give the motive and the length');
  });

  it('asks for the motive when another variable in the goal depends on the index', () => {
    expect(rejection(`
      (claim f (Pi ((n Nat) (v (Vec Nat n)) (w (Vec Nat n))) (= (Vec Nat n) w w)))
      (define-tactically f ((intro n) (intro v) (intro w) (elim-Vec v)))`)).toContain('Give the motive and the length');
  });

  it('asks for the motive when both sides of the equality mention the variable', () => {
    expect(rejection(`
      (claim k (Pi ((n Nat) (p (= Nat n n))) (= (= Nat n n) p (same n))))
      (define-tactically k ((intro n) (intro p) (elim-Equal p)))`)).toContain('Give it explicitly');
  });
});
