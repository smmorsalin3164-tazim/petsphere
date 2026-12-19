# PetSphere

**A bilingual pet directory for Bangladesh.**

PetSphere helps pet parents discover pet shops, products and services for cats, dogs, fish, birds, rabbits and small pets.

## Current status

This repository contains a responsive bilingual (Bangla/English) static directory preview, searchable demo listings, category filters, a Cloudflare D1 schema foundation, build scripts and CI validation. Demo listings are illustrative and are not verified providers. No production booking, payment, account or live database API is enabled yet.

## Local development

Requires Node.js 20+.

```bash
npm install
npm run check
npm run build
npx wrangler pages dev dist
```

## Cloudflare Pages

- Build command: `npm run build`
- Output directory: `dist`
- Production branch: `main`

See [deployment guide](docs/DEPLOYMENT.md), [feature specification](docs/FEATURE-SPEC.md) and [launch checklist](docs/LAUNCH-CHECKLIST.md).

## Project principles

- Bangla and English support.
- Bangladesh-first directory, beginning with Dhaka and expandable nationwide.
- Clear distinction between demo and verified listings.
- No fabricated reviews, providers, prices or availability.
- Privacy and animal welfare are priorities.