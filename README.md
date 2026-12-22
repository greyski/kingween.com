# kingween.com

Static site served by a Cloudflare Worker (`wrangler.jsonc`, custom domain kingween.com).

- `public/` — site files; `public/d6/` is the D6 web build (sync with `tools/sync-d6.sh`).
- `src/worker.js` — serves `/d6/daily.json` from this repo so the daily Action can publish
  by committing; everything else is static assets.
- `.github/workflows/d6-daily.yml` — generates the D6 puzzle of the day at 9am Pacific.

Deploy: `npx wrangler deploy`.
