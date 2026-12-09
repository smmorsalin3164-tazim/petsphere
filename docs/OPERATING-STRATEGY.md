# PetSphere — Business and operating strategy

## Confirmed founder decisions
- Name: PetSphere. Tagline: Everything for Every Pet.
- Scope: complete pet ecosystem; business model: marketplace.
- Initial geography: Dhaka, Bangladesh.
- Languages: Bangla and English.
- Starting budget: ৳0; prioritise free tiers and avoid paid commitments until validated.
- Visual identity: forest green #173F35, eucalyptus #729783, warm cream #F7F5EF, charcoal #252B29.
- Keep the public brand/repository name as petsphere (do not append “marketplace”).

## Marketplace model
PetSphere brings together multiple independent sellers and service providers. PetSphere facilitates discovery and, when transaction workflows are ready, ordering and service requests. Sellers remain responsible for accurate product information and agreed fulfilment; PetSphere moderates participation and coordinates platform support.

## Initial supply-side strategy
Recruit a small, manually verified cohort before broad public launch:
- Pet food and accessories shops.
- Veterinary clinics and qualified veterinary professionals.
- Grooming and boarding providers.
- Reputable adoption/rescue organisations.

Get written permission for product photos, prices, descriptions, logos and business contact information. Never scrape or invent catalogue details.

## Initial transaction rules
- One seller per order in the first checkout release.
- COD only after order confirmation, delivery, cancellation and returns are operationally defined.
- Initially seller-managed delivery or a mutually agreed courier; no promise of integrated courier tracking until implemented.
- No online payment until a provider approves the merchant and refund/settlement procedures are agreed.
- Adoption and rescue are separate, welfare-first workflows—not ordinary retail SKUs.

## Zero-budget technology approach
- GitHub repository for version control and source of truth.
- Cloudflare Pages for static hosting and Pages Functions, subject to current free-plan limits.
- Cloudflare D1 for structured data, subject to quotas and backup planning.
- Optional Cloudflare R2 for media only after reviewing current pricing/quotas; start with carefully optimised images and lawful external hosting where appropriate.
- Avoid paid services, paid plugins and paid infrastructure until real usage justifies them.
- Keep the app portable and document schema/configuration.

## Revenue hypotheses — validation required
Potential income sources: commission on completed orders, optional seller subscriptions, featured placements clearly labelled as sponsored, and advertising. No commission percentage, subscription price or advertising rate has been agreed.

## Metrics to track
Verified active sellers; approved listings; searches with results; product detail views; add-to-cart rate; checkout conversion; order confirmation and completion rates; cancellation/refund rate; service request acceptance; adoption follow-up completion; complaints and response time; seller retention; contribution margin.

## Go/no-go checklist before taking live orders
Verified sellers and listings; tested account security; accurate inventory/prices; one-seller checkout; order confirmation and fulfilment; delivery fee and serviceability; customer support; cancellation/refund process; privacy and seller terms; admin audit trail; tested backups and restore; payment-provider and legal review where applicable.
