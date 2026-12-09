# PetSphere
**Everything for Every Pet.** A bilingual (Bangla + English) complete pet ecosystem marketplace for Dhaka, Bangladesh.

## Confirmed direction
- Complete multi-vendor marketplace, not a directory-only website.
- Starting budget: ৳0. Prioritise free tiers and avoid paid commitments until validated.
- Pet shops/products, veterinary care, grooming, boarding/daycare, transport and responsible adoption/rescue.
- Bangla + English; forest green #173F35, eucalyptus #729783, warm cream #F7F5EF, charcoal #252B29.
- Brand and repository name remain `petsphere`.

## What's in this repository
- Mobile-responsive bilingual-ready storefront and demo product catalogue.
- Search, Dhaka area/category filters, favourites and local demo cart.
- Partner interest form and public Pages Functions API.
- D1 schema covering users/sessions, sellers, listings, customers/addresses, orders/items, service bookings, adoption applications, partner leads, reviews, favourites, moderation reports, seller settlements and admin audit.
- Build script, CI checks, Cloudflare deployment workflow and launch documentation.

## Current honest status
This is a development preview, **not a live commerce platform**. The product cards are sample data until approved seller listings are connected. The cart is a browser-side preview only; it does not create orders or collect payment. Authentication, secure seller/customer dashboards, admin workflows, service bookings and adoption application processing still need implementation and testing. The partner lead form requires D1 to be configured and the schema applied. Do not collect real customer passwords, accept orders or take payments through this preview.

## Local checks
Requires Node.js 22 or later:
```sh
node scripts/check-project.mjs
node scripts/build.mjs
```
The static site is generated into `dist/`. Cloudflare Pages Functions remain in the repository's `functions/` directory.

## Deploy
See [Cloudflare deployment guide](docs/DEPLOYMENT.md). For automatic deploy, add GitHub Actions secrets `CLOUDFLARE_API_TOKEN` and `CLOUDFLARE_ACCOUNT_ID`. Never commit secrets.

## Strategy and scope
- [Operating strategy](docs/OPERATING-STRATEGY.md)
- [Feature specification](docs/FEATURE-SPEC.md)
- [Project roadmap](docs/PROJECT-PLAN.md)
- [Launch checklist](docs/LAUNCH-CHECKLIST.md)
- [Security policy](SECURITY.md)

The SVG in `assets/` is a temporary brand mark. Replace it with the owner-approved final logo when provided. Privacy and terms pages are drafts and require owner/legal review before launch.
