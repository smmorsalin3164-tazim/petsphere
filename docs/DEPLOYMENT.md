# Cloudflare Pages deployment

1. Connect this repository to Cloudflare Pages.
2. Production branch: `main`.
3. Build command: `npm run build`.
4. Build output directory: `dist`.
5. Framework preset: None.
6. Deploy with the Pages Git integration. Do not use `wrangler deploy` for a Pages project.

The current release is a static directory preview. The D1 schema is a foundation only; create a real D1 database and configure its ID before enabling database-backed APIs. Do not add fake IDs or secrets to source control.