-- Additive scheduling, profile specialties and internal notifications.
CREATE TABLE doctor_specialties (
  doctor_id TEXT NOT NULL REFERENCES doctor_profiles(user_id) ON DELETE CASCADE,
  specialty_id INTEGER NOT NULL REFERENCES specialties(id) ON DELETE CASCADE,
  PRIMARY KEY(doctor_id,specialty_id)
);
CREATE TABLE working_periods (
  id INTEGER PRIMARY KEY,
  doctor_id TEXT NOT NULL REFERENCES doctor_profiles(user_id) ON DELETE CASCADE,
  weekday INTEGER NOT NULL CHECK(weekday BETWEEN 0 AND 6),
  start_time TEXT NOT NULL CHECK(length(start_time)=5),
  end_time TEXT NOT NULL CHECK(length(end_time)=5),
  slot_minutes INTEGER NOT NULL DEFAULT 30 CHECK(slot_minutes BETWEEN 10 AND 240),
  CHECK(start_time < end_time)
);
CREATE INDEX idx_working_period_doctor_day ON working_periods(doctor_id,weekday);
CREATE TABLE doctor_breaks (
  id INTEGER PRIMARY KEY,
  doctor_id TEXT NOT NULL REFERENCES doctor_profiles(user_id) ON DELETE CASCADE,
  weekday INTEGER NOT NULL CHECK(weekday BETWEEN 0 AND 6),
  start_time TEXT NOT NULL CHECK(length(start_time)=5),
  end_time TEXT NOT NULL CHECK(length(end_time)=5),
  CHECK(start_time < end_time)
);
CREATE INDEX idx_breaks_doctor_day ON doctor_breaks(doctor_id,weekday);
CREATE TABLE notifications (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  kind TEXT NOT NULL,
  title TEXT NOT NULL,
  body TEXT NOT NULL,
  read_at TEXT,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX idx_notifications_user_created ON notifications(user_id,created_at DESC);
CREATE INDEX idx_verifications_status ON doctor_verifications(status,created_at);
