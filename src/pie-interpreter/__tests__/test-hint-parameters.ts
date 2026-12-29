import { explainTactic, generateProgressiveHint } from '../solver/hint-generator';
import { TACTIC_REQUIREMENTS } from '../protocol';

// No key and no proxy: explainTactic answers from the prediction alone.
const noLlm = { apiKey: undefined, proxyUrl: undefined };

function explain(predictedTactic: string) {
  return explainTactic(noLlm, {
    predictedTactic,
    tacticCategory: 'application',
    goalType: 'Nat',
    context: [],
    level: 'full',
  });
}

describe('parameters of a hint built from a predicted tactic', () => {
  it('maps split-Pair to the protocol tactic split', async () => {
    const hint = await explain('split-Pair');
    expect(hint.tacticType).toBe('split');
    expect(hint.tacticType! in TACTIC_REQUIREMENTS).toBe(true);
  });

  it('puts the argument of apply under expression', async () => {
    const hint = await explain('apply f');
    expect(hint.tacticType).toBe('apply');
    expect(hint.parameters).toEqual({ expression: 'f' });
  });

  it('puts the argument of an eliminator alias under variableName', async () => {
    const hint = await explain('ind-nat n');
    expect(hint.tacticType).toBe('elimNat');
    expect(hint.parameters).toEqual({ variableName: 'n' });
  });

  it('keeps the whole expression of exact', async () => {
    const hint = await explain('exact (same 0)');
    expect(hint.parameters).toEqual({ expression: '(same 0)' });
  });

  it.each([
    ['exists 3 x', { expression: '3', variableName: 'x' }],
    ['exists (add1 2)', { expression: '(add1 2)' }],
    ['elim-List xs (lambda (l) Nat)', { variableName: 'xs', expression: '(lambda (l) Nat)' }],
    ['elim-Vec v (lambda (k es) Nat) n', { variableName: 'v', expression: '(lambda (k es) Nat) n' }],
    ['cong p (the (-> Nat Nat) f)', { expression: 'p (the (-> Nat Nat) f)' }],
  ])('splits the arguments of %s', async (tactic, parameters) => {
    expect((await explain(tactic)).parameters).toEqual(parameters);
  });
});

describe('the tactic a model names', () => {
  const originalFetch = globalThis.fetch;
  afterEach(() => { globalThis.fetch = originalFetch; });

  it.each([
    ['elimNat', 'elimNat'],
    ['elim-Nat', 'elimNat'],
    ['induct-on-n', undefined],
    ['toString', undefined],
    [null, undefined],
  ])('reads %s from a General LLM reply as %s', async (named, tacticType) => {
    globalThis.fetch = async () => Response.json({
      choices: [{ message: { content: JSON.stringify({ tacticType: named, explanation: 'Try it.' }) } }],
    });
    const hint = await generateProgressiveHint({ apiKey: 'key' }, {
      goalType: 'Nat', context: [], availableTactics: [], currentLevel: 'tactic',
    });
    expect(hint.explanation).toBe('Try it.');
    expect(hint.tacticType).toBe(tacticType);
  });

  it('suggests no tactic for a predicted then block', async () => {
    expect((await explain('then (intro n)')).tacticType).toBeUndefined();
  });
});
