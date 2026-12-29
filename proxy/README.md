# AI proxy

A Cloudflare Worker that holds the API keys for the public playground, so that the page never ships them.

| Route | Purpose |
|-------|---------|
| `GET /health` | Whether the Tactic LLM (a Runpod serverless endpoint) is up |
| `POST /predict` | Tactic prediction from `{goal, globalContext, localContext}`, with the same shape as `training/serve.py` |
| `POST /chat` | One completion from the General LLM (DeepSeek) for `{prompt}` |

## Deploy

```bash
cd proxy
npm install
npx wrangler secret put RUNPOD_API_KEY
npx wrangler secret put DEEPSEEK_API_KEY
npm run deploy
```

For local work, put the two secrets in `proxy/.dev.vars` (never commit it) and run `npm run dev`.

## Configure

These are in `wrangler.toml`; deploy again after a change.

- `ALLOWED_ORIGINS`: the comma-separated origins that may call the Worker. This stops other websites, not scripts, which can forge the header.
- `RUNPOD_ENDPOINT_URL`: the endpoint that serves the tactic model.
- `[[ratelimits]]`: 30 requests per minute for each client IP. Request sizes, output tokens and polling are capped in `src/index.ts`.

`.github/workflows/deploy-github-pages.yml` builds the playground with `VITE_LORA_SERVER_URL` and `VITE_GENERAL_LLM_PROXY_URL` set to the Worker's URL. Change both there if the Worker moves.

## Check

From the root of the repository: `npx tsc -p proxy` and `npx jest proxy`.
