# Security status checklist

## Implemented (baseline, not a security certification)
- Passwords are PBKDF2-SHA-256 hashed with per-account random salts; login errors are generic.
- Session tokens are random, stored as SHA-256 digests, expire after seven days, and use HttpOnly/Secure/SameSite=Strict cookies. Logout deletes server state; suspending a user deletes sessions.
- SQL uses bound values for data. Admin creation is not exposed by public registration; `npm run admin:provision` provisions an admin only with explicit deployment-time environment variables and `D1_TARGET=remote`.
- Appointment, patient-note, favorite, notification, review and verification routes perform role/ownership checks. Mutations reject mismatched Origin and `Sec-Fetch-Site: cross-site`.
- R2 keys are randomized and scoped by owner. Upload code limits size, MIME allowlists and signatures; verification objects are private and retrieved through an authenticated route. Public profile media must be referenced by a visible profile.
- Admin review/user/verification mutations produce audit entries. Appointment lifecycle writes history and notification rows in D1 batches.

## Required before production
- Add edge rate limits for login, registration, uploads, appointment requests, reviews and reports; test distributed/race behavior.
- Implement email verification, password reset, session rotation/revocation-all, password change, and operational account support.
- Enforce a trusted production-origin allowlist (not merely same-request Origin equality), explicit Fetch Metadata policy and comprehensive CSRF tests for deployment routing.
- Add malware scanning/content disarm for uploads, decode/resize/re-encode images, PDF validation, private bucket lifecycle rules and backup/retention policy. Current signature checks are not a substitute for scanning.
- Restrict admin access with MFA/least privilege, dedicated super-admin lifecycle, immutable security audit export, alerting, and review the provision script in a controlled environment.
- Add authorization fuzzing, dependency scanning, secure headers/CSP review, privacy impact assessment and independent professional security review.
- Verify Cloudflare R2/D1 limits, backups, retention, incident response, and Algerian health-data/legal requirements before real data.

## Open findings
- No rate limiting, email verification/recovery, MFA, production origin allowlist, or independent security audit is configured.
- R2 is optional in Worker deployments only if the binding is omitted; upload/verification routes return 503 in that case. Never use the local R2 emulator for production documents.
- No production deployment or production-security testing has been performed.
