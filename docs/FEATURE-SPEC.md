# PetSphere — Complete feature specification

## Product promise
One trusted place for pet parents in Dhaka to discover and eventually buy pet products, find care providers, and connect with responsible adoption/rescue organisations. PetSphere is a marketplace with transactions and service workflows in its target scope—not a directory-only listing site.

## Audiences and roles
- Visitor: browse public approved listings, search and learn.
- Customer: profile, addresses, favourites, cart, one-seller checkout, orders, service requests, reviews and support.
- Seller: shop profile, verification documents, catalogue, inventory, prices, fulfilment, orders and settlement statements.
- Service provider: clinic, veterinarian, groomer, boarding/daycare or transport profile; availability and booking requests.
- Adoption/rescue partner: verified organisation profile, animal welfare information, adoption applications and follow-up.
- Admin/moderator: verify partners, approve listings, handle reports, moderate reviews/adoption posts, manage categories, orders, disputes, commissions and audit logs.

## Marketplace categories
1. Food, treats and nutrition.
2. Toys, beds, carriers, collars, litter and accessories.
3. Health, hygiene and grooming products.
4. Pet shops and seller storefronts.
5. Veterinary doctors, clinics and health services.
6. Grooming, spa and home grooming.
7. Boarding, daycare and pet sitting.
8. Pet transport.
9. Adoption, fostering, rescue and lost/found support (separate from retail checkout).

## Customer journey
Browse → choose Dhaka area → search/filter → inspect seller and listing details → add items from one seller to cart → checkout → receive order reference → follow order status → contact support → review after completion. Mixed-seller carts must be split into separate orders or prevented at checkout; initial implementation should keep one seller per order.

## Seller journey
Partner application → identity/business verification by admin → seller account activation → shop profile → add listings and stock → moderation approval → receive order → confirm/pack/dispatch → update status → view fees and settlement records. No seller is approved automatically.

## Service journey
Discover an approved provider → inspect service area, credentials and hours → request appointment → provider confirms → customer receives status updates → service completed → review. Booking availability must not be represented as confirmed until provider accepts.

## Adoption and rescue
Only approved organisations/partners may publish. Require animal welfare details, age/sex/health/vaccination status where known, location, photos, adoption criteria and contact route. Keep adoption outside shopping cart and payments. Add reporting, follow-up and abuse escalation. Do not facilitate animal trading or unverified listings.

## Trust and safety
- Pending-by-default seller and listing moderation.
- Public listings only for approved/verified accounts.
- Report listing/provider, block abusive accounts and maintain admin audit history.
- Never expose private identity documents publicly.
- Do not store raw payment-card details.
- Collect only necessary customer data; define retention/deletion rules.
- Rate-limit public forms and authentication endpoints; use CSRF protections for cookie-authenticated mutations.
- Use secure, HttpOnly, SameSite cookies; hash passwords with a modern password KDF; rotate/revoke sessions.
- Back up D1 and test restore before transactions begin.

## Commercial rules (not yet final)
Revenue candidates: seller transaction commission, optional seller plans, clearly marked featured placements and advertising. Commission, subscription price, featured listing fee and seller settlement cycle remain unset. Do not display or enforce sample rates as agreed policy.

## Dhaka launch operations
Start with a controlled set of verified sellers and service providers across selected Dhaka areas. Confirm serviceability, delivery fee, delivery responsibility, return/cancellation process, customer support coverage and dispute owner before accepting orders. Expand areas only after fulfilment quality is measured.

## Non-goals for the first public preview
No fake checkout, fake live inventory, fake reviews, unverified veterinary claims, automatic adoption approvals, invented seller contact details, or payment collection before the operating model is ready.
