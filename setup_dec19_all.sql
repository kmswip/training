-- ONE-TIME SETUP (Dec 19, 2026): app tables + effort/weight log, Week 4 marked done, Easy Weeks loaded.
-- Paste all of this into the Supabase SQL Editor and click Run. Safe to run more than once.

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

-- Power Block Week 4 (A, B, C) was done but not logged: mark it done so the app opens on Week 5 Day A.
-- Dates are placeholders for last week; no weights are recorded for these.
INSERT INTO workouts (date, name, workout_day_id, notes)
SELECT v.d, v.n, v.id::uuid, 'Done, not logged'
FROM (VALUES
  ('2026-12-14'::date, 'Power Block W4A (not logged)', 'd0000001-0001-0001-0004-000000000001'),
  ('2026-12-16'::date, 'Power Block W4B (not logged)', 'd0000001-0001-0001-0004-000000000002'),
  ('2026-12-18'::date, 'Power Block W4C (not logged)', 'd0000001-0001-0001-0004-000000000003')
) AS v(d, n, id)
WHERE NOT EXISTS (SELECT 1 FROM workouts w WHERE w.workout_day_id::text = v.id);
-- Easy Weeks (Jan 4-24, 2027): 8 sessions, paired lifts, 3-4 reps left in the tank.
-- Paste into the Supabase SQL Editor and click Run. Safe to run more than once (it replaces this block only).
DELETE FROM program_exercises WHERE day_id IN (SELECT id FROM program_days WHERE block_id = 'a1b2c3d4-0002-0002-0002-000000000001');
DELETE FROM program_days WHERE block_id = 'a1b2c3d4-0002-0002-0002-000000000001';
DELETE FROM program_blocks WHERE id = 'a1b2c3d4-0002-0002-0002-000000000001';
INSERT INTO program_blocks (id, block_number, name, weeks, rep_scheme, style, start_date, end_date, days_per_week, notes) VALUES
('a1b2c3d4-0002-0002-0002-000000000001', 2, 'Easy Weeks', 3, '2-3 x 8-15', 'Paired', '2027-01-04', '2027-01-24', 3, 'Moderate full body after testing week. Finish every set with 3-4 reps left. Week 1 is 2 sets to find your weights. Florida Jan 15-19 is rest; walks count as Zone 2.');
INSERT INTO program_days (id, block_id, day_name, session_name, focus, order_index) VALUES
('d0000002-0002-0002-0001-000000000001', 'a1b2c3d4-0002-0002-0002-000000000001', 'Week 1 Day A', 'W1A', 'Total Body - Squat', 1),
('d0000002-0002-0002-0001-000000000002', 'a1b2c3d4-0002-0002-0002-000000000001', 'Week 1 Day B', 'W1B', 'Total Body - Hinge', 2),
('d0000002-0002-0002-0001-000000000003', 'a1b2c3d4-0002-0002-0002-000000000001', 'Week 1 Day C', 'W1C', 'Total Body - Single Leg', 3),
('d0000002-0002-0002-0002-000000000001', 'a1b2c3d4-0002-0002-0002-000000000001', 'Week 2 Day A', 'W2A', 'Total Body - Squat', 4),
('d0000002-0002-0002-0002-000000000002', 'a1b2c3d4-0002-0002-0002-000000000001', 'Week 2 Day B', 'W2B', 'Total Body - Hinge', 5),
('d0000002-0002-0002-0003-000000000001', 'a1b2c3d4-0002-0002-0002-000000000001', 'Week 3 Day A', 'W3A', 'Total Body - Squat', 6),
('d0000002-0002-0002-0003-000000000002', 'a1b2c3d4-0002-0002-0002-000000000001', 'Week 3 Day B', 'W3B', 'Total Body - Hinge', 7),
('d0000002-0002-0002-0003-000000000003', 'a1b2c3d4-0002-0002-0002-000000000001', 'Week 3 Day C', 'W3C', 'Total Body - Single Leg', 8);
INSERT INTO program_exercises (id, day_id, name, sets, reps, rest_seconds, cue, superset_group, superset_position, order_index, active) VALUES
('e0000002-0002-0001-0001-000000000001', 'd0000002-0002-0002-0001-000000000001', 'Back Squat', '2', '8', 120, 'Right knee out. Exhale, engage pelvic floor, then stand', 'A', 1, 1, true),
('e0000002-0002-0001-0001-000000000002', 'd0000002-0002-0002-0001-000000000001', 'Face Pull', '2', '15', 0, 'Light, elbows high. Active rest for the squat', 'A', 2, 2, true),
('e0000002-0002-0001-0001-000000000003', 'd0000002-0002-0002-0001-000000000001', 'Hip Thrust', '2', '10', 90, '1 sec squeeze at the top, ribs down', 'B', 1, 3, true),
('e0000002-0002-0001-0001-000000000004', 'd0000002-0002-0002-0001-000000000001', 'Single-Arm Row', '2', '10 each side', 0, 'Pull elbow to hip', 'B', 2, 4, true),
('e0000002-0002-0001-0001-000000000005', 'd0000002-0002-0002-0001-000000000001', 'Landmine Press', '2', '10', 60, 'Shoulder-friendly press. Smooth, no grinding', 'C', 1, 5, true),
('e0000002-0002-0001-0001-000000000006', 'd0000002-0002-0002-0001-000000000001', 'Farmer Carry', '2', '40 yd', 0, 'Tall and slow', 'C', 2, 6, true),
('e0000002-0002-0001-0002-000000000001', 'd0000002-0002-0002-0001-000000000002', 'Romanian Deadlift', '2', '8', 120, 'Soft knee, hips back, feel the stretch', 'A', 1, 1, true),
('e0000002-0002-0001-0002-000000000002', 'd0000002-0002-0002-0001-000000000002', 'Lat Pulldown', '2', '10', 0, 'Chest up, elbows to ribs', 'A', 2, 2, true),
('e0000002-0002-0001-0002-000000000003', 'd0000002-0002-0002-0001-000000000002', 'Rear-Foot Elevated Split Squat', '2', '10 each side', 75, 'Right side first', 'B', 1, 3, true),
('e0000002-0002-0001-0002-000000000004', 'd0000002-0002-0002-0001-000000000002', 'Pallof Press', '2', '10 each side', 0, 'Resist the twist', 'B', 2, 4, true),
('e0000002-0002-0001-0002-000000000005', 'd0000002-0002-0002-0001-000000000002', 'Push-Up', '2', '10', 60, 'Stop 3 reps short of failure; log the reps you did', 'C', 1, 5, true),
('e0000002-0002-0001-0002-000000000006', 'd0000002-0002-0002-0001-000000000002', 'Back Extension', '2', '12', 0, 'Squeeze glutes to come up', 'C', 2, 6, true),
('e0000002-0002-0001-0003-000000000001', 'd0000002-0002-0002-0001-000000000003', 'Step-Up', '2', '8 each side', 90, 'Drive through the top foot; right side first', 'A', 1, 1, true),
('e0000002-0002-0001-0003-000000000002', 'd0000002-0002-0002-0001-000000000003', 'Seated Cable Row', '2', '10', 0, 'Shoulders down', 'A', 2, 2, true),
('e0000002-0002-0001-0003-000000000003', 'd0000002-0002-0002-0001-000000000003', 'B-Stance Hip Thrust', '2', '10 each side', 75, 'Most weight on the front leg', 'B', 1, 3, true),
('e0000002-0002-0001-0003-000000000004', 'd0000002-0002-0002-0001-000000000003', 'Lateral Raise', '2', '12', 0, 'Light, slow down', 'B', 2, 4, true),
('e0000002-0002-0001-0003-000000000005', 'd0000002-0002-0002-0001-000000000003', 'Cable Abduction', '2', '15 each side', 0, 'Same cable station for all three', 'C', 1, 5, true),
('e0000002-0002-0001-0003-000000000006', 'd0000002-0002-0002-0001-000000000003', 'Cable Kickback', '2', '12 each side', 0, '', 'C', 2, 6, true),
('e0000002-0002-0001-0003-000000000007', 'd0000002-0002-0002-0001-000000000003', 'Face Pull', '2', '12', 60, 'Rest after the round', 'C', 3, 7, true),
('e0000002-0002-0001-0003-000000000008', 'd0000002-0002-0002-0001-000000000003', 'Dead Hang', '2', '40 sec', 60, 'About 10 sec short of your max', NULL, NULL, 8, true),
('e0000002-0002-0002-0001-000000000001', 'd0000002-0002-0002-0002-000000000001', 'Back Squat', '3', '8', 120, 'Right knee out. Exhale, engage pelvic floor, then stand', 'A', 1, 1, true),
('e0000002-0002-0002-0001-000000000002', 'd0000002-0002-0002-0002-000000000001', 'Face Pull', '2', '15', 0, 'Light, elbows high. Active rest for the squat', 'A', 2, 2, true),
('e0000002-0002-0002-0001-000000000003', 'd0000002-0002-0002-0002-000000000001', 'Hip Thrust', '3', '10', 90, '1 sec squeeze at the top, ribs down', 'B', 1, 3, true),
('e0000002-0002-0002-0001-000000000004', 'd0000002-0002-0002-0002-000000000001', 'Single-Arm Row', '3', '10 each side', 0, 'Pull elbow to hip', 'B', 2, 4, true),
('e0000002-0002-0002-0001-000000000005', 'd0000002-0002-0002-0002-000000000001', 'Landmine Press', '3', '10', 60, 'Shoulder-friendly press. Smooth, no grinding', 'C', 1, 5, true),
('e0000002-0002-0002-0001-000000000006', 'd0000002-0002-0002-0002-000000000001', 'Farmer Carry', '3', '40 yd', 0, 'Tall and slow', 'C', 2, 6, true),
('e0000002-0002-0002-0002-000000000001', 'd0000002-0002-0002-0002-000000000002', 'Romanian Deadlift', '3', '8', 120, 'Soft knee, hips back, feel the stretch', 'A', 1, 1, true),
('e0000002-0002-0002-0002-000000000002', 'd0000002-0002-0002-0002-000000000002', 'Lat Pulldown', '3', '10', 0, 'Chest up, elbows to ribs', 'A', 2, 2, true),
('e0000002-0002-0002-0002-000000000003', 'd0000002-0002-0002-0002-000000000002', 'Rear-Foot Elevated Split Squat', '2', '10 each side', 75, 'Right side first', 'B', 1, 3, true),
('e0000002-0002-0002-0002-000000000004', 'd0000002-0002-0002-0002-000000000002', 'Pallof Press', '2', '10 each side', 0, 'Resist the twist', 'B', 2, 4, true),
('e0000002-0002-0002-0002-000000000005', 'd0000002-0002-0002-0002-000000000002', 'Push-Up', '3', '10', 60, 'Stop 3 reps short of failure; log the reps you did', 'C', 1, 5, true),
('e0000002-0002-0002-0002-000000000006', 'd0000002-0002-0002-0002-000000000002', 'Back Extension', '3', '12', 0, 'Squeeze glutes to come up', 'C', 2, 6, true),
('e0000002-0002-0003-0001-000000000001', 'd0000002-0002-0002-0003-000000000001', 'Back Squat', '3', '8', 120, 'Right knee out. Exhale, engage pelvic floor, then stand', 'A', 1, 1, true),
('e0000002-0002-0003-0001-000000000002', 'd0000002-0002-0002-0003-000000000001', 'Face Pull', '2', '15', 0, 'Light, elbows high. Active rest for the squat', 'A', 2, 2, true),
('e0000002-0002-0003-0001-000000000003', 'd0000002-0002-0002-0003-000000000001', 'Hip Thrust', '3', '10', 90, '1 sec squeeze at the top, ribs down', 'B', 1, 3, true),
('e0000002-0002-0003-0001-000000000004', 'd0000002-0002-0002-0003-000000000001', 'Single-Arm Row', '3', '10 each side', 0, 'Pull elbow to hip', 'B', 2, 4, true),
('e0000002-0002-0003-0001-000000000005', 'd0000002-0002-0002-0003-000000000001', 'Landmine Press', '3', '10', 60, 'Shoulder-friendly press. Smooth, no grinding', 'C', 1, 5, true),
('e0000002-0002-0003-0001-000000000006', 'd0000002-0002-0002-0003-000000000001', 'Farmer Carry', '3', '40 yd', 0, 'Tall and slow', 'C', 2, 6, true),
('e0000002-0002-0003-0002-000000000001', 'd0000002-0002-0002-0003-000000000002', 'Romanian Deadlift', '3', '8', 120, 'Soft knee, hips back, feel the stretch', 'A', 1, 1, true),
('e0000002-0002-0003-0002-000000000002', 'd0000002-0002-0002-0003-000000000002', 'Lat Pulldown', '3', '10', 0, 'Chest up, elbows to ribs', 'A', 2, 2, true),
('e0000002-0002-0003-0002-000000000003', 'd0000002-0002-0002-0003-000000000002', 'Rear-Foot Elevated Split Squat', '2', '10 each side', 75, 'Right side first', 'B', 1, 3, true),
('e0000002-0002-0003-0002-000000000004', 'd0000002-0002-0002-0003-000000000002', 'Pallof Press', '2', '10 each side', 0, 'Resist the twist', 'B', 2, 4, true),
('e0000002-0002-0003-0002-000000000005', 'd0000002-0002-0002-0003-000000000002', 'Push-Up', '3', '10', 60, 'Stop 3 reps short of failure; log the reps you did', 'C', 1, 5, true),
('e0000002-0002-0003-0002-000000000006', 'd0000002-0002-0002-0003-000000000002', 'Back Extension', '3', '12', 0, 'Squeeze glutes to come up', 'C', 2, 6, true),
('e0000002-0002-0003-0003-000000000001', 'd0000002-0002-0002-0003-000000000003', 'Step-Up', '3', '8 each side', 90, 'Drive through the top foot; right side first', 'A', 1, 1, true),
('e0000002-0002-0003-0003-000000000002', 'd0000002-0002-0002-0003-000000000003', 'Seated Cable Row', '3', '10', 0, 'Shoulders down', 'A', 2, 2, true),
('e0000002-0002-0003-0003-000000000003', 'd0000002-0002-0002-0003-000000000003', 'B-Stance Hip Thrust', '3', '10 each side', 75, 'Most weight on the front leg', 'B', 1, 3, true),
('e0000002-0002-0003-0003-000000000004', 'd0000002-0002-0002-0003-000000000003', 'Lateral Raise', '2', '12', 0, 'Light, slow down', 'B', 2, 4, true),
('e0000002-0002-0003-0003-000000000005', 'd0000002-0002-0002-0003-000000000003', 'Cable Abduction', '2', '15 each side', 0, 'Same cable station for all three', 'C', 1, 5, true),
('e0000002-0002-0003-0003-000000000006', 'd0000002-0002-0002-0003-000000000003', 'Cable Kickback', '2', '12 each side', 0, '', 'C', 2, 6, true),
('e0000002-0002-0003-0003-000000000007', 'd0000002-0002-0002-0003-000000000003', 'Face Pull', '2', '12', 60, 'Rest after the round', 'C', 3, 7, true),
('e0000002-0002-0003-0003-000000000008', 'd0000002-0002-0002-0003-000000000003', 'Dead Hang', '2', '40 sec', 60, 'About 10 sec short of your max', NULL, NULL, 8, true);
SELECT 'Easy Weeks loaded' AS status, (SELECT count(*) FROM program_days WHERE block_id = 'a1b2c3d4-0002-0002-0002-000000000001') AS sessions;
