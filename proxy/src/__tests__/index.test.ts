import worker, { type Env } from '../index';

const ORIGIN = 'https://playground.example';
const env: Env = {
  RUNPOD_ENDPOINT_URL: 'https://runpod.example/v2/id',
  RUNPOD_API_KEY: 'runpod-key',
  DEEPSEEK_API_KEY: 'deepseek-key',
  ALLOWED_ORIGINS: `${ORIGIN}, http://localhost:3000`,
};

const upstream = jest.fn<Promise<Response>, [string, RequestInit?]>();
const originalFetch = globalThis.fetch;

beforeEach(() => {
  upstream.mockReset();
  globalThis.fetch = upstream as unknown as typeof fetch;
});

afterAll(() => {
  globalThis.fetch = originalFetch;
});

function send(path: string, body?: unknown, { origin = ORIGIN, overrides = {} }: { origin?: string; overrides?: Partial<Env> } = {}) {
  return worker.fetch(
    new Request(`https://proxy.example${path}`, {
      method: body === undefined ? 'GET' : 'POST',
      headers: { Origin: origin },
      body: body === undefined ? undefined : JSON.stringify(body),
    }),
    { ...env, ...overrides },
  );
}

const goal = { goal: 'Nat', globalContext: [], localContext: [{ name: 'n', type: 'Nat' }] };

describe('requests that are refused before a key is used', () => {
  afterEach(() => expect(upstream).not.toHaveBeenCalled());

  it('refuses an origin that is not allowed', async () => {
    expect((await send('/chat', { prompt: 'hi' }, { origin: 'https://other.example' })).status).toBe(403);
  });

  it('refuses a prompt over the size cap', async () => {
    expect((await send('/chat', { prompt: 'x'.repeat(32_001) })).status).toBe(400);
  });

  it('refuses a malformed prediction request', async () => {
    expect((await send('/predict', { goal: 'Nat' })).status).toBe(400);
  });

  it('refuses a client over the rate limit', async () => {
    const LIMITER = { limit: async () => ({ success: false }) };
    expect((await send('/chat', { prompt: 'hi' }, { overrides: { LIMITER } })).status).toBe(429);
  });

  it('answers 404 to an unknown route', async () => {
    expect((await send('/other')).status).toBe(404);
  });
});

it('returns only the completion, with the CORS header of the caller', async () => {
  upstream.mockResolvedValue(Response.json({
    id: 'internal',
    choices: [{ finish_reason: 'stop', message: { role: 'assistant', content: 'hello' } }],
  }));

  const response = await send('/chat', { prompt: 'hi' });

  expect(response.headers.get('Access-Control-Allow-Origin')).toBe(ORIGIN);
  expect(await response.json()).toEqual({ choices: [{ finish_reason: 'stop', message: { content: 'hello' } }] });
  expect(new Headers(upstream.mock.calls[0][1]?.headers).get('Authorization')).toBe('Bearer deepseek-key');
});

it('passes on an upstream error status but not its body', async () => {
  upstream.mockResolvedValue(new Response('account secret-detail', { status: 402 }));

  const response = await send('/chat', { prompt: 'hi' });

  expect(response.status).toBe(402);
  expect(await response.text()).not.toContain('secret-detail');
});

describe('a prediction that is still queued', () => {
  beforeEach(() => jest.useFakeTimers());
  afterEach(() => jest.useRealTimers());

  it('is polled until it completes', async () => {
    upstream
      .mockResolvedValueOnce(Response.json({ id: 'job', status: 'IN_QUEUE' }))
      .mockResolvedValueOnce(Response.json({ id: 'job', status: 'COMPLETED', output: { tactic: 'intro n', extra: 1 } }));

    const pending = send('/predict', goal);
    await jest.runAllTimersAsync();

    expect(await (await pending).json()).toEqual({ tactic: 'intro n' });
  });

  it('is given up after the polling limit', async () => {
    upstream.mockImplementation(async () => Response.json({ id: 'job', status: 'IN_QUEUE' }));

    const pending = send('/predict', goal);
    await jest.runAllTimersAsync();

    expect((await pending).status).toBe(504);
    // One /runsync request and 30 polls.
    expect(upstream).toHaveBeenCalledTimes(31);
  });
});
