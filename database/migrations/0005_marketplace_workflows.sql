-- Additive workflow metadata; preserves prior accounts and appointments.
ALTER TABLE appointments ADD COLUMN cancellation_reason TEXT;
ALTER TABLE appointments ADD COLUMN reschedule_reason TEXT;
ALTER TABLE appointments ADD COLUMN confirmed_at TEXT;
ALTER TABLE appointments ADD COLUMN rejected_at TEXT;
ALTER TABLE appointments ADD COLUMN cancelled_at TEXT;
ALTER TABLE appointments ADD COLUMN completed_at TEXT;
ALTER TABLE appointments ADD COLUMN no_show_at TEXT;
CREATE TABLE doctor_patient_notes (
  doctor_id TEXT NOT NULL REFERENCES doctor_profiles(user_id) ON DELETE CASCADE,
  patient_id TEXT NOT NULL REFERENCES patient_profiles(user_id) ON DELETE CASCADE,
  note TEXT NOT NULL DEFAULT '',
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY(doctor_id,patient_id)
);
CREATE TABLE review_reports (
  id TEXT PRIMARY KEY,
  review_id TEXT NOT NULL REFERENCES reviews(id) ON DELETE CASCADE,
  reporter_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  reason TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'open' CHECK(status IN ('open','resolved','dismissed')),
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(review_id,reporter_id)
);
CREATE INDEX idx_review_reports_status ON review_reports(status,created_at);
DROP TRIGGER prevent_doctor_double_booking;
DROP TRIGGER prevent_doctor_double_booking_update;
CREATE TRIGGER prevent_doctor_double_booking BEFORE INSERT ON appointments WHEN NEW.status IN ('pending','confirmed','rescheduled') AND EXISTS(SELECT 1 FROM appointments a WHERE a.doctor_id=NEW.doctor_id AND a.status IN ('pending','confirmed','rescheduled') AND a.starts_at < NEW.ends_at AND a.ends_at > NEW.starts_at) BEGIN SELECT RAISE(ABORT,'appointment slot unavailable'); END;
CREATE TRIGGER prevent_doctor_double_booking_update BEFORE UPDATE OF starts_at,ends_at,status,doctor_id ON appointments WHEN NEW.status IN ('pending','confirmed','rescheduled') AND EXISTS(SELECT 1 FROM appointments a WHERE a.doctor_id=NEW.doctor_id AND a.id<>NEW.id AND a.status IN ('pending','confirmed','rescheduled') AND a.starts_at < NEW.ends_at AND a.ends_at > NEW.starts_at) BEGIN SELECT RAISE(ABORT,'appointment slot unavailable'); END;
