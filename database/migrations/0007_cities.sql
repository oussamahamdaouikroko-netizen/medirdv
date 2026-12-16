CREATE TABLE cities (
  id INTEGER PRIMARY KEY,
  wilaya_code INTEGER NOT NULL REFERENCES wilayas(code) ON DELETE CASCADE,
  name_en TEXT NOT NULL,
  name_fr TEXT NOT NULL,
  name_ar TEXT NOT NULL,
  active INTEGER NOT NULL DEFAULT 1,
  UNIQUE(wilaya_code,name_en)
);
CREATE INDEX idx_cities_wilaya_active ON cities(wilaya_code,active);
