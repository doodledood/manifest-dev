-- One row per berth class and season, edited by the treasurer on the admin screen.
CREATE TABLE berth_prices (
  berth_class TEXT NOT NULL,
  season INTEGER NOT NULL,
  pence_per_night INTEGER NOT NULL CHECK (pence_per_night > 0),
  PRIMARY KEY (berth_class, season)
);
