/**
 * Example proofs for the dropdown menu
 */

export const EXAMPLE_CATEGORIES = ['Basics', 'Induction', 'Several claims', 'Advanced'] as const;

export interface ProofExample {
  id: string;
  name: string;
  category: (typeof EXAMPLE_CATEGORIES)[number];
  sourceCode: string;
  defaultClaim: string;
}

export const EXAMPLES: ProofExample[] = [
  {
    id: 'reflexivity',
    name: 'n = n',
    category: 'Basics',
    defaultClaim: 'n=n',
    sourceCode: `; Reflexivity: prove n = n for all natural numbers
(claim n=n
  (Pi ((n Nat))
    (= Nat n n)))

; Try intro n, then exact (same n).
`,
  },
  {
    id: 'zero-plus-n',
    name: '0 + n = n',
    category: 'Basics',
    defaultClaim: '0+n=n',
    sourceCode: `; Define addition
(claim +
  (-> Nat Nat Nat))

(define +
  (lambda (n j)
    (iter-Nat n j (lambda (x) (add1 x)))))

; Prove 0 + n = n
(claim 0+n=n
  (Pi ((n Nat))
    (= Nat (+ 0 n) n)))

; With our + definition, (+ 0 n) already reduces to n
; So the proof is just (same n)
`,
  },
  {
    id: 'zero-is-even',
    name: 'Zero is even',
    category: 'Basics',
    defaultClaim: 'zero-is-even',
    sourceCode: `; Define addition
(claim +
  (-> Nat Nat Nat))

(define +
  (lambda (n j)
    (iter-Nat n j (lambda (x) (add1 x)))))

; Define double
(claim double
  (-> Nat Nat))

(define double
  (lambda (n)
    (iter-Nat n 0 (+ 2))))

; Even means there exists a half such that n = double(half)
(claim Even
  (-> Nat U))

(define Even
  (lambda (n)
    (Sigma ((half Nat))
      (= Nat n (double half)))))

; Prove zero is even: half = 0, and 0 = double(0) = 0
(claim zero-is-even
  (Even 0))

; Use exists with the witness 0, then exact (same 0).
`,
  },
  {
    id: 'either-elim',
    name: 'Either to Nat',
    category: 'Basics',
    defaultClaim: 'either-to-nat',
    sourceCode: `; Convert Either Nat Atom to Nat
; Left case: return the Nat
; Right case: return 0

(claim either-to-nat
  (Pi ((e (Either Nat Atom)))
    Nat))

; Use elim-Either to case analyze
; Left branch: intro n, exact n
; Right branch: intro a, exact 0
`,
  },
  {
    id: 'identity',
    name: 'Identity function',
    category: 'Basics',
    defaultClaim: 'identity',
    sourceCode: `; Polymorphic identity function
; For any type A and value x:A, return x

(claim identity
  (Pi ((A U) (x A))
    A))

; Proof: intro A, intro x, exact x
`,
  },
  {
    id: 'list-length',
    name: 'List length',
    category: 'Induction',
    defaultClaim: 'list-length',
    sourceCode: `; Compute the length of any list
; Base (nil): 0
; Step (:: x rest): add1 of recursive length

(claim list-length
  (Pi ((E U) (xs (List E)))
    Nat))

; Use elim-List for induction
; nil case: exact 0
; cons case: intro x, intro rest, intro ih, exact (add1 ih)
`,
  },
  {
    id: 'pair-swap',
    name: 'Pair of numbers',
    category: 'Basics',
    defaultClaim: 'pair-proof',
    sourceCode: `; Construct a pair of natural numbers
; First component: 10
; Second component: 20

(claim pair-proof
  (Sigma ((x Nat))
    Nat))

; Use split-Pair to break it into two goals
; First goal: exact 10
; Second goal: exact 20
`,
  },
  {
    id: 'right-zero-reuse',
    name: 'n + 0 = n, and its reuse',
    category: 'Induction',
    defaultClaim: '+-right-zero',
    sourceCode: `; Prove +-right-zero by induction on n: elim-Nat, then cong in the step.
; Then choose the claim use-right-zero, and drop +-right-zero on its goal.

; Define addition
(claim +
  (-> Nat Nat Nat))

(define +
  (lambda (n j)
    (iter-Nat n j (lambda (x) (add1 x)))))

(claim +-right-zero
  (Pi ((n Nat))
    (= Nat (+ n 0) n)))

(claim use-right-zero
  (Pi ((n Nat))
    (= Nat (+ n 0) n)))
`,
  },
  {
    id: 'multi-proof-simple',
    name: 'Reuse a theorem',
    category: 'Several claims',
    defaultClaim: 'self-eq',
    sourceCode: `; Prove self-eq with intro and exact.
; Then choose the claim reuse-eq, and drop self-eq from the Library on its goal.

(claim self-eq
  (Pi ((n Nat))
    (= Nat n n)))

(claim reuse-eq
  (Pi ((n Nat))
    (= Nat n n)))
`,
  },
  {
    id: 'multi-proof-pair',
    name: 'Reuse a pair',
    category: 'Several claims',
    defaultClaim: 'five-pair',
    sourceCode: `; Prove five-pair: split-Pair, exact 5, exact 10.
; Then choose the claim same-pair, and drop five-pair from the Library on its goal.

(claim five-pair
  (Sigma ((x Nat))
    Nat))

(claim same-pair
  (Sigma ((x Nat))
    Nat))
`,
  },
  {
    id: 'mp-01-linear-chain',
    name: 'Chain of three theorems',
    category: 'Several claims',
    defaultClaim: 'thm-A',
    sourceCode: `; Prove thm-A. Then prove thm-B with thm-A, and thm-C with thm-B:
; intro n, then exact (thm-A n).

(claim thm-A
  (Pi ((n Nat))
    (= Nat n n)))

(claim thm-B
  (Pi ((n Nat))
    (= Nat n n)))

(claim thm-C
  (Pi ((n Nat))
    (= Nat n n)))
`,
  },
  {
    id: 'mp-02-diamond-deps',
    name: 'Two theorems used in one',
    category: 'Several claims',
    defaultClaim: 'left-val',
    sourceCode: `; Prove left-val and right-val: split-Pair, then a number for each part.
; Then use both in combined: exact (car left-val), exact (cdr right-val).

(claim left-val
  (Sigma ((x Nat))
    Nat))

(claim right-val
  (Sigma ((x Nat))
    Nat))

(claim combined
  (Sigma ((x Nat))
    Nat))
`,
  },
  {
    id: 'mp-03-intro-exact-basic',
    name: 'Three small functions',
    category: 'Basics',
    defaultClaim: 'id-nat',
    sourceCode: `; Three functions, each with intro n and one exact:
; n for id-nat, 0 for const-zero, (add1 n) for succ.

(claim id-nat
  (Pi ((n Nat))
    Nat))

(claim const-zero
  (Pi ((n Nat))
    Nat))

(claim succ
  (Pi ((n Nat))
    Nat))
`,
  },
  {
    id: 'mp-04-split-chain',
    name: 'Chain of pairs',
    category: 'Several claims',
    defaultClaim: 'pair-1',
    sourceCode: `; Build pair-1 with split-Pair, exact 1, exact 2.
; Build pair-2 from it: exact (car pair-1), exact (add1 (cdr pair-1)).
; Build pair-3 from pair-2 in the same way.

(claim pair-1
  (Sigma ((x Nat))
    Nat))

(claim pair-2
  (Sigma ((x Nat))
    Nat))

(claim pair-3
  (Sigma ((x Nat))
    Nat))
`,
  },
  {
    id: 'mp-05-either-left-right',
    name: 'Build and use an Either',
    category: 'Basics',
    defaultClaim: 'choose-left',
    sourceCode: `; Prove choose-left with go-Left and choose-right with go-Right.
; For either-to-nat: intro e, elim-Either on e, then a number in each case.

(claim choose-left
  (Either Nat Atom))

(claim choose-right
  (Either Nat Atom))

(claim either-to-nat
  (Pi ((e (Either Nat Atom)))
    Nat))
`,
  },
  {
    id: 'mp-06-induction-then-reuse',
    name: 'Induction, then reuse',
    category: 'Induction',
    defaultClaim: 'self-equal',
    sourceCode: `; Prove self-equal by elim-Nat on n; the step is exact (cong ih (+ 1)).
; Then drop self-equal from the Library on the goal of self-equal-copy.

(claim self-equal
  (Pi ((n Nat))
    (= Nat n n)))

(claim self-equal-copy
  (Pi ((n Nat))
    (= Nat n n)))
`,
  },
  {
    id: 'mp-07-todo-then-finish',
    name: 'Sketch with todo',
    category: 'Several claims',
    defaultClaim: 'func-A',
    sourceCode: `; Sketch both claims with intro n, then todo.
; Then choose each claim again, and finish it: exact (add1 n), exact (func-A n).

(claim func-A
  (Pi ((n Nat))
    Nat))

(claim func-B
  (Pi ((n Nat))
    Nat))
`,
  },
  {
    id: 'mp-08-nested-split',
    name: 'Nested pairs',
    category: 'Several claims',
    defaultClaim: 'inner-pair',
    sourceCode: `; Build inner-pair with split-Pair.
; Then build wrapper: split-Pair, exact 99, exact inner-pair.

(claim inner-pair
  (Sigma ((x Nat))
    Nat))

(claim wrapper
  (Sigma ((n Nat))
    (Sigma ((x Nat))
      Nat)))
`,
  },
  {
    id: 'mp-09-multi-intro',
    name: 'Functions of two arguments',
    category: 'Several claims',
    defaultClaim: 'add',
    sourceCode: `; For add: intro a, intro b, exact (iter-Nat a b (lambda (x) (add1 x))).
; Then use it: (add n 10) for add-to-ten, and (add n n) for double.

(claim add
  (Pi ((a Nat) (b Nat))
    Nat))

(claim add-to-ten
  (Pi ((n Nat))
    Nat))

(claim double
  (Pi ((n Nat))
    Nat))
`,
  },
  {
    id: 'mp-10-equality-chain',
    name: 'Pair of equalities',
    category: 'Several claims',
    defaultClaim: 'zero-eq',
    sourceCode: `; Prove zero-eq and one-eq with exact, then use both in eq-pair:
; split-Pair, then drop each theorem on its goal.

(claim zero-eq
  (= Nat 0 0))

(claim one-eq
  (= Nat 1 1))

(claim eq-pair
  (Sigma ((p (= Nat 0 0)))
    (= Nat 1 1)))
`,
  },
  {
    id: 'mp-11-five-step',
    name: 'Five claims that build up',
    category: 'Advanced',
    defaultClaim: 'step-1',
    sourceCode: `; Prove the five claims in order. step-2 uses step-1, step-4 pairs step-1
; with (same step-1), and step-5 uses (car step-4) and step-2.

(claim step-1
  Nat)

(claim step-2
  Nat)

(claim step-3
  (= Nat 42 42))

(claim step-4
  (Sigma ((n Nat))
    (= Nat n n)))

(claim step-5
  (Sigma ((n Nat))
    Nat))
`,
  },
  {
    id: 'mp-12-list-induction-reuse',
    name: 'List length, then reuse',
    category: 'Induction',
    defaultClaim: 'my-length',
    sourceCode: `; Prove my-length by elim-List on xs: exact 0, then exact (add1 ih).
; Then use it for nat-list-length: intro xs, exact (my-length Nat xs).

(claim my-length
  (Pi ((E U) (xs (List E)))
    Nat))

(claim nat-list-length
  (Pi ((xs (List Nat)))
    Nat))
`,
  },
  {
    id: 'mp-13-apply-tactic',
    name: 'The apply tactic',
    category: 'Several claims',
    defaultClaim: 'add1-fn',
    sourceCode: `; Prove add1-fn: intro n, exact (add1 n).
; Then prove get-a-nat with apply add1-fn, which leaves its argument to prove.

(claim add1-fn
  (Pi ((n Nat))
    Nat))

(claim get-a-nat
  Nat)
`,
  },
  {
    id: 'mp-14-mixed-tactics',
    name: 'Pairs and choices',
    category: 'Several claims',
    defaultClaim: 'mk-nat',
    sourceCode: `; Prove mk-nat with a number, and mk-pair from it with split-Pair.
; Then go-Left and exact (car mk-pair) for mk-left; go-Right and an atom,
; such as 'done, for mk-right.

(claim mk-nat
  Nat)

(claim mk-pair
  (Sigma ((x Nat))
    Nat))

(claim mk-left
  (Either Nat Atom))

(claim mk-right
  (Either Nat Atom))
`,
  },
  {
    id: 'mp-15-definitions-and-claims',
    name: 'Theorems about a definition',
    category: 'Advanced',
    defaultClaim: 'double-5',
    sourceCode: `; my-double computes, so exact (same 10) proves double-5 and
; exact (same 0) proves double-0. Then use both in double-pair.

(claim my-double
  (-> Nat Nat))

(define my-double
  (lambda (n)
    (iter-Nat n 0 (lambda (x) (add1 (add1 x))))))

(claim double-5
  (= Nat (my-double 5) 10))

(claim double-0
  (= Nat (my-double 0) 0))

(claim double-pair
  (Sigma ((p (= Nat (my-double 5) 10)))
    (= Nat (my-double 0) 0)))
`,
  },
  {
    id: 'even-or-odd',
    name: 'Every number is even or odd',
    category: 'Advanced',
    defaultClaim: 'even-or-odd',
    sourceCode: `; Define addition and double
(claim +
  (-> Nat Nat Nat))

(define +
  (lambda (n j)
    (iter-Nat n j (lambda (x) (add1 x)))))

(claim double
  (-> Nat Nat))

(define double
  (lambda (n)
    (iter-Nat n 0 (+ 2))))

; Define Even and Odd predicates
(claim Even
  (-> Nat U))

(define Even
  (lambda (n)
    (Sigma ((half Nat))
      (= Nat n (double half)))))

(claim Odd
  (-> Nat U))

(define Odd
  (lambda (n)
    (Sigma ((half Nat))
      (= Nat n (add1 (double half))))))

; Helper: zero is even
(claim zero-is-even
  (Even 0))

(define zero-is-even
  (cons 0 (same 0)))

; Helper: if n is even, add1 n is odd
(claim add1-even->odd
  (Pi ((n Nat))
    (-> (Even n)
        (Odd (add1 n)))))

(define add1-even->odd
  (lambda (n en)
    (cons (car en)
          (cong (cdr en) (+ 1)))))

; Helper: if n is odd, add1 n is even
(claim add1-odd->even
  (Pi ((n Nat))
    (-> (Odd n)
        (Even (add1 n)))))

(define add1-odd->even
  (lambda (n on)
    (cons (add1 (car on))
          (cong (cdr on) (+ 1)))))

; Main theorem: every Nat is either even or odd
(claim even-or-odd
  (Pi ((n Nat))
    (Either (Even n) (Odd n))))

; Proof uses ind-Nat:
; Base: left zero-is-even
; Step: case on whether n-1 is even or odd
`,
  },
];

/**
 * Get an example by ID
 */
export function getExampleById(id: string): ProofExample | undefined {
  return EXAMPLES.find((e) => e.id === id);
}
