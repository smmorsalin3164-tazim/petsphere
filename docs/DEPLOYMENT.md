# Cloudflare Pages deployment

## Connect GitHub
1. Cloudflare Dashboard → Workers & Pages → Create → Pages → Connect to Git.
2. Select `smmorsalin3164-tazim/petsphere` and production branch `main`.
3. Framework preset: None; build command: leave empty; build output directory: `/`.
4. Deploy. The site is not live until this completes successfully.

## Create D1
1. Cloudflare Dashboard → Storage & databases → D1 SQL database → Create.
2. Name the database `petsphere-db`; copy its database ID.
3. Replace `REPLACE_WITH_CLOUDFLARE_D1_DATABASE_ID` in `wrangler.toml`.
4. In the Pages project, Settings → Functions → D1 database bindings: variable name `DB`, choose `petsphere-db`.
5. Apply `database/schema.sql` to the intended D1 database once using the D1 console or Wrangler.

## Verify
- Open `/api/health`; the JSON response reports whether D1 is bound.
- Open `/api/categories`.
- Submit the partner interest form after D1 is configured and the schema has been applied.
- Inspect Pages Functions logs if a request fails.

## Before public launch
- Replace the temporary SVG mark with the owner-approved final PetSphere logo.
- Replace sample catalogue data with real, permissioned seller listings.
- Implement secure authentication, role-based permissions, seller verification and admin tools.
- Complete and test cart, checkout, COD, order status, cancellation, refund and notification flows.
- Publish privacy, terms, seller agreement, returns/refunds, delivery and complaint policies.
- Confirm current Bangladesh legal requirements and payment-provider terms with qualified local advice.
- Configure support contacts, backups, monitoring, abuse controls and custom domain.

Never commit API keys, passwords, admin secrets, Cloudflare credentials or customer data to GitHub.
