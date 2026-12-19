-- New tables for the training app (check-ins, tests, cardio, settings)
-- Paste into Supabase SQL Editor and click Run. Safe to run more than once.

CREATE TABLE IF NOT EXISTS checkins (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  date date NOT NULL DEFAULT current_date,
  workout_day_id uuid,
  recovery text,            -- green | yellow | red
  sleep_hours numeric,
  cycle_phase text,         -- menstrual | follicular | ovulation | luteal | none
  energy text,              -- low | normal | high
  pain jsonb DEFAULT '[]',  -- [{"area":"Right shoulder","level":4}]
  mods jsonb DEFAULT '[]',  -- modifications accepted for the session
  notes text,
  created_at timestamptz DEFAULT now()
);

CREATE TABLE IF NOT EXISTS test_results (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  date date NOT NULL DEFAULT current_date,
  test text NOT NULL,
  value numeric,
  unit text,
  notes text,
  created_at timestamptz DEFAULT now()
);

CREATE TABLE IF NOT EXISTS cardio_log (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  date date NOT NULL DEFAULT current_date,
  kind text,                -- zone2 | intervals | walk | other
  activity text,
  minutes numeric,
  notes text,
  created_at timestamptz DEFAULT now()
);

CREATE TABLE IF NOT EXISTS app_settings (
  key text PRIMARY KEY,
  value jsonb,
  updated_at timestamptz DEFAULT now()
);

CREATE TABLE IF NOT EXISTS body_log (
  date date PRIMARY KEY,    -- one row per day
  weight numeric,           -- morning weight, lb
  protein numeric,          -- grams for the day
  notes text,
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE checkins     ENABLE ROW LEVEL SECURITY;
ALTER TABLE body_log     ENABLE ROW LEVEL SECURITY;
ALTER TABLE test_results ENABLE ROW LEVEL SECURITY;
ALTER TABLE cardio_log   ENABLE ROW LEVEL SECURITY;
ALTER TABLE app_settings ENABLE ROW LEVEL SECURITY;

DO $$
DECLARE t text;
BEGIN
  FOREACH t IN ARRAY ARRAY['checkins','test_results','cardio_log','app_settings','body_log'] LOOP
    EXECUTE format('DROP POLICY IF EXISTS app_all ON %I', t);
    EXECUTE format('CREATE POLICY app_all ON %I FOR ALL TO anon USING (true) WITH CHECK (true)', t);
  END LOOP;
END $$;

-- Let the app delete a set you logged by mistake
DROP POLICY IF EXISTS app_delete_sets ON sets;
CREATE POLICY app_delete_sets ON sets FOR DELETE TO anon USING (true);

-- Let the app save "reps left in the tank" on a set after you log it
DROP POLICY IF EXISTS app_update_sets ON sets;
CREATE POLICY app_update_sets ON sets FOR UPDATE TO anon USING (true) WITH CHECK (true);

-- April 2026 baseline, so Progress can compare against it
INSERT INTO test_results (date, test, value, unit, notes)
SELECT * FROM (VALUES
  ('2026-04-20'::date, 'Body weight',      136.7, 'lb',   'Evolt 360, fasted'),
  ('2026-04-20'::date, 'Body fat',          26.9, '%',    'Evolt 360'),
  ('2026-04-20'::date, 'FFMI',              16.1, '',     'Evolt 360'),
  ('2026-04-20'::date, 'Dead hang',         52,   'sec',  'Fresh'),
  ('2026-04-20'::date, 'Broad jump',        74,   'in',   '6''2"'),
  ('2026-04-21'::date, 'Push-ups',          15,   'reps', 'Unbroken'),
  ('2026-04-21'::date, 'Squat 1RM',         165,  'lb',   ''),
  ('2026-04-21'::date, 'Deadlift 1RM',      175,  'lb',   ''),
  ('2026-04-21'::date, 'Pull-up assist',    48,   'lb',   'Machine assist, lower is better'),
  ('2026-04-23'::date, 'Cooper run',        1.25, 'mi',   '12 min'),
  ('2026-04-24'::date, '30-sec bike',       13,   'cal',  '')
) AS v(date, test, value, unit, notes)
WHERE NOT EXISTS (SELECT 1 FROM test_results WHERE date = '2026-04-20' AND test = 'FFMI');

INSERT INTO app_settings (key, value) VALUES ('pullup_stage', '1')
ON CONFLICT (key) DO NOTHING;

SELECT 'Setup done' AS status, (SELECT count(*) FROM test_results) AS test_rows;
