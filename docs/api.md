# Worker API (current implementation)

All routes are served by the Worker under `/api`. JSON requests use `Content-Type: application/json`; session routes use `credentials: include`. Responses are JSON with `cache-control: no-store`. Errors use `{ "error": "…" }`.

| Method | Path | Auth | Behavior |
|---|---|---|---|
| GET | `/api/health` | Public | Health response |
| POST | `/api/uploads?purpose=profile\|verification` | Doctor | R2 upload; images up to 2 MB, verification docs up to 5 MB, MIME/signature checked. Requires `UPLOADS` binding |
| GET | `/api/media/profile/:doctorId/:object` | Public | Streams an image only when a visible profile references its R2 key |
| GET | `/api/admin/verifications/:id/document` | Admin or owning doctor | Streams private R2 document with attachment/no-store headers |
| DELETE | `/api/uploads?key=...` | Owning doctor | Deletes own profile image or pending verification document |
| GET | `/api/doctors?q=&wilaya=&specialty=&minPrice=&maxPrice=&page=` | Public | Search visible, active doctor profiles; 20 items/page |
| GET | `/api/specialties` | Public | Lists active seeded specialties and live doctor counts |
| GET | `/api/specialties/:slug` | Public | Returns specialty details and live count |
| GET | `/api/wilayas` | Public | Lists the 58 seeded wilayas |
| POST | `/api/register` | Public | Creates patient or doctor account and session. Requires `fullName`, `email`, `password` (12+ chars), `role`; doctor also needs `clinicName`, `wilaya`, `city`, `address`. Patient supports optional `wilaya`, `city`, `phone` |
| POST | `/api/login` | Public | Checks email/password and establishes a session cookie |
| POST | `/api/logout` | Session optional | Deletes current session and clears cookie |
| GET | `/api/me` | Session | Returns current account identity |
| GET | `/api/doctors/:slug` | Public | Returns one visible doctor profile and linked specialty names |
| GET/POST | `/api/favorites` | Patient | Lists/adds the patient's saved doctors |
| DELETE | `/api/favorites/:doctorId` | Patient | Removes one of the current patient's favorites |
| GET | `/api/profile` | Session | Returns only the authenticated user's own profile |
| PATCH | `/api/profile` | Doctor/patient | Edits a limited allowlist of own profile fields; doctors may add specialty slugs that already exist |
| GET/PUT | `/api/working-hours` | Doctor | Reads/replaces own weekly work periods and breaks; validates ranges and nested breaks |
| GET | `/api/availability?doctorId=&date=YYYY-MM-DD` | Public | Computes remaining server-side slots in Africa/Algiers time, excluding configured breaks, blocks, and active requests |
| GET/POST | `/api/blocked-dates` | Doctor | Lists/adds own unavailable date ranges; POST body uses ISO `startsAt`, `endsAt`, and optional `reason` |
| DELETE | `/api/blocked-dates/:id` | Owning doctor | Removes only the current doctor's blocked range |
| GET | `/api/appointments` | Patient/doctor | Returns only the authenticated user's own appointment list (as patient or clinician) |
| POST | `/api/appointments` | Patient | Requests a slot using `doctorId`, `date`, `time`, optional `reason`; server re-checks hours, breaks, blocks, existing requests and the overlap trigger |
| PATCH | `/api/appointments/:id` | Owning patient/doctor | Patient can cancel or request rescheduling; doctor can confirm/reject/cancel/complete/no-show, or reschedule with a new server-validated date/time |
| POST | `/api/verification` | Doctor | Submits a document object key that must exist in private R2 |
| GET | `/api/doctor/patients?q=` | Doctor | Lists patients with appointment history in own practice only |
| GET/PUT | `/api/doctor/patients/:patientId/note` | Owning doctor | Reads/writes a private note only for an existing own-practice patient |
| GET | `/api/notifications` | Session | Returns the current user's notification history and unread count |
| PATCH | `/api/notifications/:id`, `/api/notifications/read-all` | Session | Marks only own notifications read |
| POST | `/api/reviews` | Patient | Submits pending 1–5 review for own completed appointment; unique appointment constraint prevents duplicates |
| GET | `/api/doctors/:slug/reviews` | Public | Returns published reviews and computed average/count |
| POST | `/api/reviews/:id/report` | Session | Reports review for moderation |
| GET/PATCH | `/api/admin/reviews` and `/api/admin/reviews/:id` | Admin | Lists pending reviews/open reports and moderates reviews |
| GET | `/api/doctor/overview` | Doctor | Database-derived today/week/month appointment, patient and status counts; revenue is null without payment data |
| GET | `/api/patient/overview` | Patient | Own upcoming/history/favorites/unread counts |
| GET | `/api/admin/overview` | Admin | Database-derived totals and appointment status counts |
| GET/PATCH | `/api/admin/users` and `/api/admin/users/:id` | Admin | Searches users and suspends/restores accounts; suspension invalidates sessions |
| GET | `/api/admin/appointments`, `/api/admin/audit-logs` | Admin | Monitors appointments and audit activity |
| POST/PATCH/DELETE | `/api/admin/specialties` and `/api/admin/specialties/:id` | Admin | Manages categories; removal is soft deactivation |
| GET | `/api/wilayas/:code/cities` | Public | Lists active cities for a wilaya |
| POST/PATCH | `/api/admin/cities` and `/api/admin/cities/:id` | Admin | Manages translated city records |
| PATCH | `/api/admin/wilayas` | Admin | Enables/disables a wilaya |
| GET | `/api/admin/verifications` | Admin | Lists pending verification requests without exposing object keys |
| PATCH | `/api/admin/verifications/:id` | Admin | Approves/rejects and writes an audit event; approval requires the private object to exist |

The UI currently connects to doctor search, authentication/session restoration, profile settings, weekly schedules, booking slots, appointment lists/actions, favorites, notifications and a limited admin overview/verification review panel. Other listed admin, review, city/wilaya and patient-management functions are available as API routes but do not yet have complete dedicated screens. Vite proxies `/api` to the local Worker in development; run `npx wrangler dev` alongside Vite.

Review `docs/security-checklist.md` for limitations. Production R2 configuration, rate limiting, account recovery/email verification, full localization, complete dashboard/admin screens and production deployment/security validation remain outstanding. Do not handle real patient data until the security checklist is addressed and reviewed.
