# PetSphere launch checklist

## GitHub and code
- [x] Main branch and documented product scope.
- [x] Responsive bilingual-ready homepage and demo catalogue.
- [x] D1 schema foundation.
- [x] CI validation workflow.
- [x] Optional Cloudflare Pages deploy workflow.
- [ ] Final owner-approved logo file.
- [ ] Complete language coverage and accessibility review.
- [ ] Automated API/database tests and production security review.

## Cloudflare configuration (owner action)
- [ ] Create Pages project named petsphere, connected to this GitHub repository, production branch main.
- [ ] Create D1 database petsphere-db.
- [ ] Bind D1 to Pages Functions using binding name DB.
- [ ] Apply database/schema.sql to the intended database.
- [ ] Set GitHub Actions repository secrets CLOUDFLARE_API_TOKEN and CLOUDFLARE_ACCOUNT_ID if using automated deployment.
- [ ] Configure custom domain and DNS if desired.
- [ ] Verify /api/health and /api/categories in the deployed environment.

## Business readiness
- [ ] Confirm business/legal identity and support contact.
- [ ] Approve seller verification requirements and seller agreement.
- [ ] Agree commission, settlement, seller payouts and dispute ownership.
- [ ] Agree delivery coverage, fees, returns, cancellations and refunds.
- [ ] Select payment method/provider and complete merchant onboarding.
- [ ] Approve privacy, terms, cookies/data retention and complaint policies.
- [ ] Verify providers' professional credentials and adoption/rescue partners.
- [ ] Prepare customer support and emergency escalation procedures.

## Before public commerce
- [ ] Implement and test customer/seller authentication and role permissions.
- [ ] Implement seller portal and admin moderation panel.
- [ ] Implement live product inventory, cart and one-seller checkout.
- [ ] Implement order lifecycle, delivery, cancellation, refund and notifications.
- [ ] Implement service booking and adoption partner workflows.
- [ ] Perform security review, backup/restore drill and end-to-end tests.
