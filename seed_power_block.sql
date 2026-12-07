-- Power Block Seed Script
-- Run this in Supabase SQL Editor
-- Clears any existing power block data and inserts fresh

-- Step 1: Insert program block
INSERT INTO program_blocks (id, block_number, name, weeks, rep_scheme, style, start_date, days_per_week, notes)
VALUES (
  'a1b2c3d4-0001-0001-0001-000000000001',
  1,
  'Power Block',
  5,
  '3x3',
  'Contrast',
  '2026-11-24',
  3,
  'W1-W2: straight sets. W3-W5: contrast pairs (heavy lift -> plyometric). Progressive overload each week.'
);

-- Step 2: Insert program days (15 total: 5 weeks x 3 days)
-- Day A = Lower Power, Day B = Upper Power, Day C = Total Body / Athletic

INSERT INTO program_days (id, block_id, day_name, session_name, focus, order_index) VALUES
-- Week 1
('d0000001-0001-0001-0001-000000000001', 'a1b2c3d4-0001-0001-0001-000000000001', 'Week 1 Day A', 'W1A', 'Lower Power', 1),
('d0000001-0001-0001-0001-000000000002', 'a1b2c3d4-0001-0001-0001-000000000001', 'Week 1 Day B', 'W1B', 'Upper Power', 2),
('d0000001-0001-0001-0001-000000000003', 'a1b2c3d4-0001-0001-0001-000000000001', 'Week 1 Day C', 'W1C', 'Total Body', 3),
-- Week 2
('d0000001-0001-0001-0002-000000000001', 'a1b2c3d4-0001-0001-0001-000000000001', 'Week 2 Day A', 'W2A', 'Lower Power', 4),
('d0000001-0001-0001-0002-000000000002', 'a1b2c3d4-0001-0001-0001-000000000001', 'Week 2 Day B', 'W2B', 'Upper Power', 5),
('d0000001-0001-0001-0002-000000000003', 'a1b2c3d4-0001-0001-0001-000000000001', 'Week 2 Day C', 'W2C', 'Total Body', 6),
-- Week 3
('d0000001-0001-0001-0003-000000000001', 'a1b2c3d4-0001-0001-0001-000000000001', 'Week 3 Day A', 'W3A', 'Lower Power - Contrast', 7),
('d0000001-0001-0001-0003-000000000002', 'a1b2c3d4-0001-0001-0001-000000000001', 'Week 3 Day B', 'W3B', 'Upper Power - Contrast', 8),
('d0000001-0001-0001-0003-000000000003', 'a1b2c3d4-0001-0001-0001-000000000001', 'Week 3 Day C', 'W3C', 'Total Body - Contrast', 9),
-- Week 4
('d0000001-0001-0001-0004-000000000001', 'a1b2c3d4-0001-0001-0001-000000000001', 'Week 4 Day A', 'W4A', 'Lower Power - Contrast', 10),
('d0000001-0001-0001-0004-000000000002', 'a1b2c3d4-0001-0001-0001-000000000001', 'Week 4 Day B', 'W4B', 'Upper Power - Contrast', 11),
('d0000001-0001-0001-0004-000000000003', 'a1b2c3d4-0001-0001-0001-000000000001', 'Week 4 Day C', 'W4C', 'Total Body - Contrast', 12),
-- Week 5
('d0000001-0001-0001-0005-000000000001', 'a1b2c3d4-0001-0001-0001-000000000001', 'Week 5 Day A', 'W5A', 'Lower Power - Peak', 13),
('d0000001-0001-0001-0005-000000000002', 'a1b2c3d4-0001-0001-0001-000000000001', 'Week 5 Day B', 'W5B', 'Upper Power - Peak', 14),
('d0000001-0001-0001-0005-000000000003', 'a1b2c3d4-0001-0001-0001-000000000001', 'Week 5 Day C', 'W5C', 'Total Body - Peak', 15);

-- Step 3: Insert exercises
-- Using superset_group to pair contrast sets (e.g. 'A' = squat + box jump)

-- =====================
-- DAY A EXERCISES (same for all weeks, weights tracked in sets table)
-- W1A
INSERT INTO program_exercises (id, day_id, name, sets, reps, rest_seconds, cue, superset_group, superset_position, order_index, active) VALUES
('e0001001-0001-0001-0001-000000000001', 'd0000001-0001-0001-0001-000000000001', 'Back Squat', '3', '5', 180, 'Brace hard, drive floor away', NULL, NULL, 1, true),
('e0001001-0001-0001-0001-000000000002', 'd0000001-0001-0001-0001-000000000001', 'Romanian Deadlift', '3', '5', 180, 'Hip hinge, soft knee, feel the stretch', NULL, NULL, 2, true),
('e0001001-0001-0001-0001-000000000003', 'd0000001-0001-0001-0001-000000000001', 'Box Jump', '3', '5', 90, 'Full reset each rep', NULL, NULL, 3, true),
('e0001001-0001-0001-0001-000000000004', 'd0000001-0001-0001-0001-000000000001', 'Lateral Bound', '3', '5', 90, 'Stick the landing before next rep', NULL, NULL, 4, true),
('e0001001-0001-0001-0001-000000000005', 'd0000001-0001-0001-0001-000000000001', 'Single-Arm Farmer Carry', '3', '40ft each side', 60, 'Fight the lean', NULL, NULL, 5, true),
('e0001001-0001-0001-0001-000000000006', 'd0000001-0001-0001-0001-000000000001', 'Copenhagen Plank', '3', '20 sec each side', 60, 'Hips level, don''t let them drop', NULL, NULL, 6, true),
('e0001001-0001-0001-0001-000000000007', 'd0000001-0001-0001-0001-000000000001', 'Med Ball Rotational Slam', '3', '8 each side', 60, 'Full hip rotation, not just arms', NULL, NULL, 7, true);

-- W2A (same exercises, slightly heavier)
INSERT INTO program_exercises (id, day_id, name, sets, reps, rest_seconds, cue, superset_group, superset_position, order_index, active) VALUES
('e0001002-0001-0001-0002-000000000001', 'd0000001-0001-0001-0002-000000000001', 'Back Squat', '3', '5', 180, 'Brace hard, drive floor away', NULL, NULL, 1, true),
('e0001002-0001-0001-0002-000000000002', 'd0000001-0001-0001-0002-000000000001', 'Romanian Deadlift', '3', '5', 180, 'Hip hinge, soft knee, feel the stretch', NULL, NULL, 2, true),
('e0001002-0001-0001-0002-000000000003', 'd0000001-0001-0001-0002-000000000001', 'Box Jump', '3', '5', 90, 'Full reset each rep', NULL, NULL, 3, true),
('e0001002-0001-0001-0002-000000000004', 'd0000001-0001-0001-0002-000000000001', 'Lateral Bound', '3', '5', 90, 'Stick the landing before next rep', NULL, NULL, 4, true),
('e0001002-0001-0001-0002-000000000005', 'd0000001-0001-0001-0002-000000000001', 'Single-Arm Farmer Carry', '3', '40ft each side', 60, 'Fight the lean', NULL, NULL, 5, true),
('e0001002-0001-0001-0002-000000000006', 'd0000001-0001-0001-0002-000000000001', 'Copenhagen Plank', '3', '25 sec each side', 60, 'Hips level', NULL, NULL, 6, true),
('e0001002-0001-0001-0002-000000000007', 'd0000001-0001-0001-0002-000000000001', 'Med Ball Rotational Slam', '3', '8 each side', 60, 'Full hip rotation', NULL, NULL, 7, true);

-- W3A (contrast: 3x3, squat+box jump paired, RDL+broad jump paired)
INSERT INTO program_exercises (id, day_id, name, sets, reps, rest_seconds, cue, superset_group, superset_position, order_index, active) VALUES
('e0001003-0001-0001-0003-000000000001', 'd0000001-0001-0001-0003-000000000001', 'Back Squat', '3', '3', 90, 'Heavy — RPE 7-8', 'A', 1, 1, true),
('e0001003-0001-0001-0003-000000000002', 'd0000001-0001-0001-0003-000000000001', 'Box Jump', '3', '3', 180, 'Max height, full effort', 'A', 2, 2, true),
('e0001003-0001-0001-0003-000000000003', 'd0000001-0001-0001-0003-000000000001', 'Romanian Deadlift', '3', '3', 90, 'Heavy — RPE 7-8', 'B', 1, 3, true),
('e0001003-0001-0001-0003-000000000004', 'd0000001-0001-0001-0003-000000000001', 'Broad Jump', '3', '3', 180, 'Max distance', 'B', 2, 4, true),
('e0001003-0001-0001-0003-000000000005', 'd0000001-0001-0001-0003-000000000001', 'Lateral Bound', '3', '3 each side', 90, 'Stick the landing', NULL, NULL, 5, true),
('e0001003-0001-0001-0003-000000000006', 'd0000001-0001-0001-0003-000000000001', 'Single-Arm Farmer Carry', '3', '40ft each side', 60, 'Fight the lean', NULL, NULL, 6, true),
('e0001003-0001-0001-0003-000000000007', 'd0000001-0001-0001-0003-000000000001', 'Copenhagen Plank', '3', '20-30 sec each side', 60, 'Hips level', NULL, NULL, 7, true),
('e0001003-0001-0001-0003-000000000008', 'd0000001-0001-0001-0003-000000000001', 'Med Ball Rotational Slam', '3', '8 each side', 60, 'Full hip rotation', NULL, NULL, 8, true);

-- W4A (contrast, push weight)
INSERT INTO program_exercises (id, day_id, name, sets, reps, rest_seconds, cue, superset_group, superset_position, order_index, active) VALUES
('e0001004-0001-0001-0004-000000000001', 'd0000001-0001-0001-0004-000000000001', 'Back Squat', '3', '3', 90, 'Heavier than W3', 'A', 1, 1, true),
('e0001004-0001-0001-0004-000000000002', 'd0000001-0001-0001-0004-000000000001', 'Box Jump', '3', '3', 180, 'Max height', 'A', 2, 2, true),
('e0001004-0001-0001-0004-000000000003', 'd0000001-0001-0001-0004-000000000001', 'Romanian Deadlift', '3', '3', 90, 'Heavier than W3', 'B', 1, 3, true),
('e0001004-0001-0001-0004-000000000004', 'd0000001-0001-0001-0004-000000000001', 'Broad Jump', '3', '3', 180, 'Max distance', 'B', 2, 4, true),
('e0001004-0001-0001-0004-000000000005', 'd0000001-0001-0001-0004-000000000001', 'Lateral Bound', '3', '3 each side', 90, 'Stick the landing', NULL, NULL, 5, true),
('e0001004-0001-0001-0004-000000000006', 'd0000001-0001-0001-0004-000000000001', 'Single-Arm Farmer Carry', '3', '40ft each side', 60, 'Fight the lean', NULL, NULL, 6, true),
('e0001004-0001-0001-0004-000000000007', 'd0000001-0001-0001-0004-000000000001', 'Copenhagen Plank', '3', '30 sec each side', 60, 'Hips level', NULL, NULL, 7, true),
('e0001004-0001-0001-0004-000000000008', 'd0000001-0001-0001-0004-000000000001', 'Med Ball Rotational Slam', '3', '8 each side', 60, 'Full hip rotation', NULL, NULL, 8, true);

-- W5A (peak week — 2x3, max effort)
INSERT INTO program_exercises (id, day_id, name, sets, reps, rest_seconds, cue, superset_group, superset_position, order_index, active) VALUES
('e0001005-0001-0001-0005-000000000001', 'd0000001-0001-0001-0005-000000000001', 'Back Squat', '2', '3', 120, 'Peak weight — best of the block', 'A', 1, 1, true),
('e0001005-0001-0001-0005-000000000002', 'd0000001-0001-0001-0005-000000000001', 'Box Jump', '2', '3', 180, 'Max height', 'A', 2, 2, true),
('e0001005-0001-0001-0005-000000000003', 'd0000001-0001-0001-0005-000000000001', 'Romanian Deadlift', '2', '3', 120, 'Peak weight', 'B', 1, 3, true),
('e0001005-0001-0001-0005-000000000004', 'd0000001-0001-0001-0005-000000000001', 'Broad Jump', '2', '3', 180, 'Max distance', 'B', 2, 4, true),
('e0001005-0001-0001-0005-000000000005', 'd0000001-0001-0001-0005-000000000001', 'Lateral Bound', '2', '3 each side', 90, 'Stick the landing', NULL, NULL, 5, true),
('e0001005-0001-0001-0005-000000000006', 'd0000001-0001-0001-0005-000000000001', 'Single-Arm Farmer Carry', '2', '40ft each side', 60, 'Fight the lean', NULL, NULL, 6, true),
('e0001005-0001-0001-0005-000000000007', 'd0000001-0001-0001-0005-000000000001', 'Copenhagen Plank', '2', '30 sec each side', 60, 'Hips level', NULL, NULL, 7, true),
('e0001005-0001-0001-0005-000000000008', 'd0000001-0001-0001-0005-000000000001', 'Med Ball Rotational Slam', '2', '8 each side', 60, 'Full hip rotation', NULL, NULL, 8, true);

-- =====================
-- DAY B EXERCISES — Upper Power
-- W1B
INSERT INTO program_exercises (id, day_id, name, sets, reps, rest_seconds, cue, superset_group, superset_position, order_index, active) VALUES
('e0002001-0001-0001-0001-000000000001', 'd0000001-0001-0001-0001-000000000002', 'Bench Press', '3', '5', 180, 'Full retraction, controlled descent', NULL, NULL, 1, true),
('e0002001-0001-0001-0001-000000000002', 'd0000001-0001-0001-0001-000000000002', 'Bent-Over Row', '3', '5', 180, 'Pull to hip, not chest', NULL, NULL, 2, true),
('e0002001-0001-0001-0001-000000000003', 'd0000001-0001-0001-0001-000000000002', 'Med Ball Chest Pass', '3', '5', 90, 'Explosive — push through the ball', NULL, NULL, 3, true),
('e0002001-0001-0001-0001-000000000004', 'd0000001-0001-0001-0001-000000000002', 'Band Pull-Apart', '3', '12', 60, 'Squeeze at end range', NULL, NULL, 4, true),
('e0002001-0001-0001-0001-000000000005', 'd0000001-0001-0001-0001-000000000002', 'Dead Bug', '3', '8 each side', 60, 'Low back stays flat', NULL, NULL, 5, true);

-- W2B
INSERT INTO program_exercises (id, day_id, name, sets, reps, rest_seconds, cue, superset_group, superset_position, order_index, active) VALUES
('e0002002-0001-0001-0002-000000000001', 'd0000001-0001-0001-0002-000000000002', 'Bench Press', '3', '5', 180, 'Full retraction, controlled descent', NULL, NULL, 1, true),
('e0002002-0001-0001-0002-000000000002', 'd0000001-0001-0001-0002-000000000002', 'Bent-Over Row', '3', '5', 180, 'Pull to hip, not chest', NULL, NULL, 2, true),
('e0002002-0001-0001-0002-000000000003', 'd0000001-0001-0001-0002-000000000002', 'Med Ball Chest Pass', '3', '5', 90, 'Explosive', NULL, NULL, 3, true),
('e0002002-0001-0001-0002-000000000004', 'd0000001-0001-0001-0002-000000000002', 'Band Pull-Apart', '3', '12', 60, 'Squeeze at end range', NULL, NULL, 4, true),
('e0002002-0001-0001-0002-000000000005', 'd0000001-0001-0001-0002-000000000002', 'Dead Bug', '3', '8 each side', 60, 'Low back stays flat', NULL, NULL, 5, true);

-- W3B (contrast)
INSERT INTO program_exercises (id, day_id, name, sets, reps, rest_seconds, cue, superset_group, superset_position, order_index, active) VALUES
('e0002003-0001-0001-0003-000000000001', 'd0000001-0001-0001-0003-000000000002', 'Bench Press', '3', '3', 90, 'Heavy — RPE 7-8', 'A', 1, 1, true),
('e0002003-0001-0001-0003-000000000002', 'd0000001-0001-0001-0003-000000000002', 'Med Ball Chest Pass', '3', '3', 180, 'Max explosion off chest', 'A', 2, 2, true),
('e0002003-0001-0001-0003-000000000003', 'd0000001-0001-0001-0003-000000000002', 'Bent-Over Row', '3', '3', 90, 'Heavy — RPE 7-8', 'B', 1, 3, true),
('e0002003-0001-0001-0003-000000000004', 'd0000001-0001-0001-0003-000000000002', 'Band Pull-Apart', '3', '8', 180, 'Explosive — fast hands apart', 'B', 2, 4, true),
('e0002003-0001-0001-0003-000000000005', 'd0000001-0001-0001-0003-000000000002', 'Single-Arm Farmer Carry', '3', '40ft each side', 60, 'Fight the lean', NULL, NULL, 5, true),
('e0002003-0001-0001-0003-000000000006', 'd0000001-0001-0001-0003-000000000002', 'Copenhagen Plank', '3', '20-30 sec each side', 60, 'Hips level', NULL, NULL, 6, true),
('e0002003-0001-0001-0003-000000000007', 'd0000001-0001-0001-0003-000000000002', 'Med Ball Rotational Slam', '3', '8 each side', 60, 'Full hip rotation', NULL, NULL, 7, true);

-- W4B
INSERT INTO program_exercises (id, day_id, name, sets, reps, rest_seconds, cue, superset_group, superset_position, order_index, active) VALUES
('e0002004-0001-0001-0004-000000000001', 'd0000001-0001-0001-0004-000000000002', 'Bench Press', '3', '3', 90, 'Heavier than W3', 'A', 1, 1, true),
('e0002004-0001-0001-0004-000000000002', 'd0000001-0001-0001-0004-000000000002', 'Med Ball Chest Pass', '3', '3', 180, 'Max explosion', 'A', 2, 2, true),
('e0002004-0001-0001-0004-000000000003', 'd0000001-0001-0001-0004-000000000002', 'Bent-Over Row', '3', '3', 90, 'Heavier than W3', 'B', 1, 3, true),
('e0002004-0001-0001-0004-000000000004', 'd0000001-0001-0001-0004-000000000002', 'Band Pull-Apart', '3', '8', 180, 'Explosive', 'B', 2, 4, true),
('e0002004-0001-0001-0004-000000000005', 'd0000001-0001-0001-0004-000000000002', 'Single-Arm Farmer Carry', '3', '40ft each side', 60, 'Fight the lean', NULL, NULL, 5, true),
('e0002004-0001-0001-0004-000000000006', 'd0000001-0001-0001-0004-000000000002', 'Copenhagen Plank', '3', '30 sec each side', 60, 'Hips level', NULL, NULL, 6, true),
('e0002004-0001-0001-0004-000000000007', 'd0000001-0001-0001-0004-000000000002', 'Med Ball Rotational Slam', '3', '8 each side', 60, 'Full hip rotation', NULL, NULL, 7, true);

-- W5B
INSERT INTO program_exercises (id, day_id, name, sets, reps, rest_seconds, cue, superset_group, superset_position, order_index, active) VALUES
('e0002005-0001-0001-0005-000000000001', 'd0000001-0001-0001-0005-000000000002', 'Bench Press', '2', '3', 120, 'Peak weight', 'A', 1, 1, true),
('e0002005-0001-0001-0005-000000000002', 'd0000001-0001-0001-0005-000000000002', 'Med Ball Chest Pass', '2', '3', 180, 'Max explosion', 'A', 2, 2, true),
('e0002005-0001-0001-0005-000000000003', 'd0000001-0001-0001-0005-000000000002', 'Bent-Over Row', '2', '3', 120, 'Peak weight', 'B', 1, 3, true),
('e0002005-0001-0001-0005-000000000004', 'd0000001-0001-0001-0005-000000000002', 'Band Pull-Apart', '2', '8', 180, 'Explosive', 'B', 2, 4, true),
('e0002005-0001-0001-0005-000000000005', 'd0000001-0001-0001-0005-000000000002', 'Single-Arm Farmer Carry', '2', '40ft each side', 60, 'Fight the lean', NULL, NULL, 5, true),
('e0002005-0001-0001-0005-000000000006', 'd0000001-0001-0001-0005-000000000002', 'Copenhagen Plank', '2', '30 sec each side', 60, 'Hips level', NULL, NULL, 6, true),
('e0002005-0001-0001-0005-000000000007', 'd0000001-0001-0001-0005-000000000002', 'Med Ball Rotational Slam', '2', '8 each side', 60, 'Full hip rotation', NULL, NULL, 7, true);

-- =====================
-- DAY C EXERCISES — Total Body / Athletic
-- W1C
INSERT INTO program_exercises (id, day_id, name, sets, reps, rest_seconds, cue, superset_group, superset_position, order_index, active) VALUES
('e0003001-0001-0001-0001-000000000001', 'd0000001-0001-0001-0001-000000000003', 'Trap Bar Deadlift', '3', '5', 180, 'Push floor away, hips and shoulders rise together', NULL, NULL, 1, true),
('e0003001-0001-0001-0001-000000000002', 'd0000001-0001-0001-0001-000000000003', 'Push Press', '3', '5', 180, 'Dip-drive, lock out overhead', NULL, NULL, 2, true),
('e0003001-0001-0001-0001-000000000003', 'd0000001-0001-0001-0001-000000000003', 'Broad Jump', '3', '5', 90, 'Max distance', NULL, NULL, 3, true),
('e0003001-0001-0001-0001-000000000004', 'd0000001-0001-0001-0001-000000000003', 'Med Ball Rotational Slam', '3', '8 each side', 60, 'Full hip rotation', NULL, NULL, 4, true),
('e0003001-0001-0001-0001-000000000005', 'd0000001-0001-0001-0001-000000000003', 'Copenhagen Plank', '3', '20 sec each side', 60, 'Hips level', NULL, NULL, 5, true);

-- W2C
INSERT INTO program_exercises (id, day_id, name, sets, reps, rest_seconds, cue, superset_group, superset_position, order_index, active) VALUES
('e0003002-0001-0001-0002-000000000001', 'd0000001-0001-0001-0002-000000000003', 'Trap Bar Deadlift', '3', '5', 180, 'Push floor away, hips and shoulders rise together', NULL, NULL, 1, true),
('e0003002-0001-0001-0002-000000000002', 'd0000001-0001-0001-0002-000000000003', 'Push Press', '3', '5', 180, 'Dip-drive, lock out overhead', NULL, NULL, 2, true),
('e0003002-0001-0001-0002-000000000003', 'd0000001-0001-0001-0002-000000000003', 'Broad Jump', '3', '5', 90, 'Max distance', NULL, NULL, 3, true),
('e0003002-0001-0001-0002-000000000004', 'd0000001-0001-0001-0002-000000000003', 'Med Ball Rotational Slam', '3', '8 each side', 60, 'Full hip rotation', NULL, NULL, 4, true),
('e0003002-0001-0001-0002-000000000005', 'd0000001-0001-0001-0002-000000000003', 'Copenhagen Plank', '3', '25 sec each side', 60, 'Hips level', NULL, NULL, 5, true);

-- W3C (contrast)
INSERT INTO program_exercises (id, day_id, name, sets, reps, rest_seconds, cue, superset_group, superset_position, order_index, active) VALUES
('e0003003-0001-0001-0003-000000000001', 'd0000001-0001-0001-0003-000000000003', 'Trap Bar Deadlift', '3', '3', 90, 'Heavy — RPE 7-8', 'A', 1, 1, true),
('e0003003-0001-0001-0003-000000000002', 'd0000001-0001-0001-0003-000000000003', 'Broad Jump', '3', '3', 180, 'Max distance', 'A', 2, 2, true),
('e0003003-0001-0001-0003-000000000003', 'd0000001-0001-0001-0003-000000000003', 'Push Press', '3', '3', 90, 'Heavy — RPE 7-8', 'B', 1, 3, true),
('e0003003-0001-0001-0003-000000000004', 'd0000001-0001-0001-0003-000000000003', 'Med Ball Chest Pass', '3', '3', 180, 'Explosive', 'B', 2, 4, true),
('e0003003-0001-0001-0003-000000000005', 'd0000001-0001-0001-0003-000000000003', 'Single-Arm Farmer Carry', '3', '40ft each side', 60, 'Fight the lean', NULL, NULL, 5, true),
('e0003003-0001-0001-0003-000000000006', 'd0000001-0001-0001-0003-000000000003', 'Copenhagen Plank', '3', '20-30 sec each side', 60, 'Hips level', NULL, NULL, 6, true),
('e0003003-0001-0001-0003-000000000007', 'd0000001-0001-0001-0003-000000000003', 'Med Ball Rotational Slam', '3', '8 each side', 60, 'Full hip rotation', NULL, NULL, 7, true);

-- W4C
INSERT INTO program_exercises (id, day_id, name, sets, reps, rest_seconds, cue, superset_group, superset_position, order_index, active) VALUES
('e0003004-0001-0001-0004-000000000001', 'd0000001-0001-0001-0004-000000000003', 'Trap Bar Deadlift', '3', '3', 90, 'Heavier than W3', 'A', 1, 1, true),
('e0003004-0001-0001-0004-000000000002', 'd0000001-0001-0001-0004-000000000003', 'Broad Jump', '3', '3', 180, 'Max distance', 'A', 2, 2, true),
('e0003004-0001-0001-0004-000000000003', 'd0000001-0001-0001-0004-000000000003', 'Push Press', '3', '3', 90, 'Heavier than W3', 'B', 1, 3, true),
('e0003004-0001-0001-0004-000000000004', 'd0000001-0001-0001-0004-000000000003', 'Med Ball Chest Pass', '3', '3', 180, 'Explosive', 'B', 2, 4, true),
('e0003004-0001-0001-0004-000000000005', 'd0000001-0001-0001-0004-000000000003', 'Single-Arm Farmer Carry', '3', '40ft each side', 60, 'Fight the lean', NULL, NULL, 5, true),
('e0003004-0001-0001-0004-000000000006', 'd0000001-0001-0001-0004-000000000003', 'Copenhagen Plank', '3', '30 sec each side', 60, 'Hips level', NULL, NULL, 6, true),
('e0003004-0001-0001-0004-000000000007', 'd0000001-0001-0001-0004-000000000003', 'Med Ball Rotational Slam', '3', '8 each side', 60, 'Full hip rotation', NULL, NULL, 7, true);

-- W5C
INSERT INTO program_exercises (id, day_id, name, sets, reps, rest_seconds, cue, superset_group, superset_position, order_index, active) VALUES
('e0003005-0001-0001-0005-000000000001', 'd0000001-0001-0001-0005-000000000003', 'Trap Bar Deadlift', '2', '3', 120, 'Peak weight', 'A', 1, 1, true),
('e0003005-0001-0001-0005-000000000002', 'd0000001-0001-0001-0005-000000000003', 'Broad Jump', '2', '3', 180, 'Max distance', 'A', 2, 2, true),
('e0003005-0001-0001-0005-000000000003', 'd0000001-0001-0001-0005-000000000003', 'Push Press', '2', '3', 120, 'Peak weight', 'B', 1, 3, true),
('e0003005-0001-0001-0005-000000000004', 'd0000001-0001-0001-0005-000000000003', 'Med Ball Chest Pass', '2', '3', 180, 'Explosive', 'B', 2, 4, true),
('e0003005-0001-0001-0005-000000000005', 'd0000001-0001-0001-0005-000000000003', 'Single-Arm Farmer Carry', '2', '40ft each side', 60, 'Fight the lean', NULL, NULL, 5, true),
('e0003005-0001-0001-0005-000000000006', 'd0000001-0001-0001-0005-000000000003', 'Copenhagen Plank', '2', '30 sec each side', 60, 'Hips level', NULL, NULL, 6, true),
('e0003005-0001-0001-0005-000000000007', 'd0000001-0001-0001-0005-000000000003', 'Med Ball Rotational Slam', '2', '8 each side', 60, 'Full hip rotation', NULL, NULL, 7, true);
