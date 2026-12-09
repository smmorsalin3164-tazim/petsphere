# Cloudflare Pages deployment

## Option A — Connect GitHub (simplest)
1. Cloudflare Dashboard → Workers & Pages → Create → Pages → Connect to Git.
2. Select `smmorsalin3164-tazim/petsphere`, production branch `main`.
3. Framework preset: None; build command: `node scripts/build.mjs`; build output directory: `dist`.
4. Deploy. The public site exists only after Cloudflare reports a successful deployment.

## Option B — Automatic deployment from GitHub Actions
The repository includes `.github/workflows/deploy-cloudflare.yml`. In GitHub → Settings → Secrets and variables → Actions, create:
- `CLOUDFLARE_API_TOKEN`: a narrowly scoped token with the permissions needed to deploy to the intended Pages project.
- `CLOUDFLARE_ACCOUNT_ID`: your Cloudflare account identifier (not a secret, but store it as a repository secret for workflow convenience).

Never paste the token into chat or commit it. Once both secrets exist and the Cloudflare Pages project `petsphere` has been created, pushes to the configured paths on main can deploy automatically. You can also run the workflow manually from Actions.

## D1 database setup
1. Cloudflare Dashboard → Storage & databases → D1 SQL database → Create database `petsphere-db`.
2. Open the Pages project → Settings → Functions → D1 database bindings.
3. Add binding variable name `DB` and select `petsphere-db`.
4. Apply `database/schema.sql` to this new database once using the D1 console or Wrangler.
5. Check `/api/health`; it should report `database: true`.

The database ID and credentials intentionally do not live in Git. The D1 binding is configured in the Cloudflare dashboard.

## Smoke checks
- `/` renders the storefront.
- `/api/health` reports service and database binding status.
- `/api/categories` returns category data.
- `/api/listings` returns only approved product listings when D1 is configured.
- Submit the partner interest form only after the schema is applied.

## Before public commerce
- Replace temporary logo with the approved brand asset.
- Add real seller listings only with seller permission and admin approval.
- Implement secure authentication, customer/seller/admin dashboards and role-based authorisation.
- Implement server-side cart validation, one-seller checkout, COD order lifecycle, refunds and notifications.
- Implement service booking and verified adoption/rescue workflows.
- Complete security review, rate limits, backup/restore drill and end-to-end tests.
- Complete privacy, terms, seller agreement, returns/refunds, delivery and complaint policies with current Bangladesh legal review.
- Confirm support contacts, delivery coverage, payment-provider merchant approval and settlement rules.

No payment gateway, courier integration, paid subscription or commission rate is assumed to be agreed.
