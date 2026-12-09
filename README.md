# PetSphere
**Everything for Every Pet.** A bilingual (Bangla + English) pet ecosystem marketplace foundation for Dhaka, Bangladesh.

PetSphere is planned as a complete multi-vendor marketplace—not just a business directory. The long-term scope includes pet products and shops, veterinary care, grooming, boarding/daycare, pet transport, and responsible adoption/rescue discovery.

## Repository contents
- Responsive Bangla-first website with an English language toggle.
- Product catalogue preview, category filters, Dhaka area filter, saved-item interaction and product details.
- Partner expression-of-interest form.
- Cloudflare Pages Functions API: `/api/health`, `/api/categories`, `/api/listings`, `/api/leads`.
- Cloudflare D1 schema for sellers, listings, customers, orders, order items, service bookings, partner leads, reviews, favourites and admin audit events.
- Product roadmap and Cloudflare setup guide.

## Honest launch status
The visible catalogue is sample/demo content. Seller accounts, customer authentication, live verified listings, cart/checkout, payment gateway, order fulfilment, service booking, adoption submissions and admin operations are **not live yet**. The partner form needs a configured D1 database. Do not accept customer payments or promise completed orders until those workflows and policies are implemented and tested.

## Brand system
- Forest green `#173F35`
- Eucalyptus `#729783`
- Warm cream `#F7F5EF`
- Charcoal `#252B29`
- Languages: Bangla + English
- Initial market: Dhaka, Bangladesh

## Deploy
Follow [Cloudflare deployment instructions](docs/DEPLOYMENT.md). The current site is not publicly deployed until the GitHub repository is connected to Cloudflare Pages and a deployment succeeds.

## Product roadmap
See [PROJECT-PLAN.md](docs/PROJECT-PLAN.md). The SVG in `assets/` is a temporary repository mark; replace it with the owner-approved final logo asset when supplied.

No open-source licence has been selected. All rights reserved by the repository owner unless a licence is added.
