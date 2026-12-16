# Medirdv — Healthcare, Connected

Medirdv is an incremental healthcare discovery and appointment MVP for Algeria. It uses React/Vite and a Cloudflare Worker with D1. The public directory is database-backed; no sample doctor records are shown. This is **not production-ready for real patient or medical data** until the remaining security, privacy, upload, localization and operational work listed below is completed and reviewed.

## Local development

Requirements: Node.js 20+, npm, Wrangler 4+ (install globally or use `npx wrangler`).

```sh
npm install
# Terminal 1: initialize local D1 and run the Worker
npx wrangler d1 migrations apply medirdv --local
npx wrangler dev --ip 0.0.0.0
# Terminal 2: run the Vite client (proxies /api to Worker port 8787)
npm run dev
```

Then open the Vite URL. `npm run build` creates `dist/`; `npm run preview` serves the static build. `npm test` runs unit tests. `npm run test:api` runs actual HTTP requests against the local Worker and D1, and requires the Worker/database above to be running.

## Database and migrations

`database/migrations/` is additive (0001–0007) and includes normalized accounts, hashed-token sessions, appointment workflow metadata, scheduling/favorites/notifications/reviews/notes/reports, 27 seeded specialties, 58 wilayas and a cities table. To check or apply local schema updates, use `npx wrangler d1 migrations apply medirdv --local`. Back up production data using D1 export/backup procedures documented by Cloudflare before applying remote migrations. This repository has not been connected to a production database.

The D1 schema stores appointment timestamps as UTC ISO strings; scheduling interprets appointment requests in `Africa/Algiers` (UTC+01:00). D1 overlap triggers provide the final double-booking guard in addition to server-side slot validation.

## Current functionality

- Patient and doctor registration; login/logout; session restoration using secure HttpOnly cookies.
- Database-backed doctor search/public profiles, seeded specialties and wilaya directory.
- Own-account profile editing; doctors can select specialties and configure weekly periods/breaks and blocked date ranges.
- Server-calculated availability and appointment requests; doctor confirmation/rejection/cancellation/completion/no-show/rescheduling, patient cancellation/reschedule requests, history and status notifications.
- Patient favorites, role-scoped appointment lists, doctor patient list/private notes, verified-appointment reviews, moderation/report APIs, notification center, admin overview/user controls/audit APIs.
- Optional R2 upload endpoints for profile images and private verification documents (secure authorized retrieval); local Wrangler emulates R2.
- Admin provisioning command (`npm run admin:provision`) requires explicit `D1_TARGET=remote`, database/email/name/password environment variables; public signup cannot create admin roles.
- Testable scheduling module and live D1 + local R2 workflow (`tests/integration/api-smoke.js`).

See `docs/api.md` for current routes and `docs/implementation-plan.md` for scope and remaining work.

## Cloudflare configuration and deployment

`wrangler.toml` contains a local all-zero D1 ID as a safe template. Create a real D1 database, replace that ID, create the R2 bucket (`npx wrangler r2 bucket create medirdv-private`), and run `npx wrangler d1 migrations apply medirdv --remote` only after reviewing the target and taking a backup. Deploy the API with `npx wrangler deploy`. Provision an admin only through `D1_TARGET=remote D1_DATABASE=medirdv ADMIN_EMAIL=... ADMIN_NAME=... ADMIN_PASSWORD=... npm run admin:provision` in a protected deployment terminal; use a unique strong password from a secret manager. Configure secrets/bindings using Wrangler/Cloudflare dashboard—not Git—and set up Cloudflare Pages with `/api/*` routed to this Worker and same-origin cookies. No production URL or deployment has been verified.

GitHub Pages serves static assets only and cannot host the Worker or D1 database. Add GitHub Actions deployment only after Cloudflare project IDs, secure CI credentials, production origins and migrations are configured. Do not commit Cloudflare credentials.

## Known limitations and security status

- Rate limiting, email verification/account recovery, MFA, production origin allowlisting, malware scanning/image re-encoding, complete audit coverage and independent security/privacy review remain outstanding.
- Admin dashboard is limited to overview and verification UI; management routes exist for users, specialties, cities, moderation and audit, but their dedicated screens are incomplete.
- Role-based overview dialogs, doctor patient directory/private notes, notification center and a limited admin overview/verification panel are implemented; full-page calendar/statistics/admin-management screens and reminder delivery remain incomplete.
- Arabic/French translation dictionaries, persistent language preference and complete RTL layout are not implemented; the current interface remains primarily English.
- R2 is optional and must be configured for remote Worker deployments; local emulator tests do not validate production bucket policies or backups.
- Do not treat UI/profile/booking workflows as medical advice or emergency care. Never enter real sensitive health data into an unreviewed deployment.
