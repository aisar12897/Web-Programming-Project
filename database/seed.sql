-- All names, programme codes, fees and requirements below are fictional.
-- They are not official UTM admissions information.
-- One-time starter fixtures for a fresh schema; reimporting will fail on keys.
USE group1_course_finder;
START TRANSACTION;

INSERT INTO faculty (id, name) VALUES
(1, 'Sample Faculty of Computing'),
(2, 'Sample Faculty of Engineering'),
(3, 'Sample Faculty of Business'),
(4, 'Sample Faculty of Science');

INSERT INTO programme
(id, faculty_id, code, name, level, field, description, fee_amount, fee_currency, fee_basis) VALUES
(1, 1, 'DEMO-C01', 'Sample Computing Programme 01', 'Undergraduate', 'Computing', 'Fictional programme for team testing.', 18000.00, 'MYR', 'Fictional total for testing'),
(2, 1, 'DEMO-C02', 'Sample Computing Programme 02', 'Undergraduate', 'Computing', 'Fictional programme for team testing.', 19000.00, 'MYR', 'Fictional total for testing'),
(3, 1, 'DEMO-C03', 'Sample Computing Programme 03', 'Undergraduate', 'Computing', 'Fictional programme for team testing.', 20000.00, 'MYR', 'Fictional total for testing'),
(4, 1, 'DEMO-C04', 'Sample Computing Programme 04', 'Postgraduate', 'Computing', 'Fictional programme for team testing.', 21000.00, 'MYR', 'Fictional total for testing'),
(5, 1, 'DEMO-C05', 'Sample Computing Programme 05', 'Postgraduate', 'Computing', 'Fictional programme for team testing.', 22000.00, 'MYR', 'Fictional total for testing'),
(6, 2, 'DEMO-E01', 'Sample Engineering Programme 01', 'Undergraduate', 'Engineering', 'Fictional programme for team testing.', 18500.00, 'MYR', 'Fictional total for testing'),
(7, 2, 'DEMO-E02', 'Sample Engineering Programme 02', 'Undergraduate', 'Engineering', 'Fictional programme for team testing.', 19500.00, 'MYR', 'Fictional total for testing'),
(8, 2, 'DEMO-E03', 'Sample Engineering Programme 03', 'Undergraduate', 'Engineering', 'Fictional programme for team testing.', 20500.00, 'MYR', 'Fictional total for testing'),
(9, 2, 'DEMO-E04', 'Sample Engineering Programme 04', 'Postgraduate', 'Engineering', 'Fictional programme for team testing.', 21500.00, 'MYR', 'Fictional total for testing'),
(10, 2, 'DEMO-E05', 'Sample Engineering Programme 05', 'Postgraduate', 'Engineering', 'Fictional programme for team testing.', 22500.00, 'MYR', 'Fictional total for testing'),
(11, 3, 'DEMO-B01', 'Sample Business Programme 01', 'Undergraduate', 'Business', 'Fictional programme for team testing.', 16000.00, 'MYR', 'Fictional total for testing'),
(12, 3, 'DEMO-B02', 'Sample Business Programme 02', 'Undergraduate', 'Business', 'Fictional programme for team testing.', 17000.00, 'MYR', 'Fictional total for testing'),
(13, 3, 'DEMO-B03', 'Sample Business Programme 03', 'Undergraduate', 'Business', 'Fictional programme for team testing.', 18000.00, 'MYR', 'Fictional total for testing'),
(14, 3, 'DEMO-B04', 'Sample Business Programme 04', 'Postgraduate', 'Business', 'Fictional programme for team testing.', 19000.00, 'MYR', 'Fictional total for testing'),
(15, 3, 'DEMO-B05', 'Sample Business Programme 05', 'Postgraduate', 'Business', 'Fictional programme for team testing.', 20000.00, 'MYR', 'Fictional total for testing'),
(16, 4, 'DEMO-S01', 'Sample Science Programme 01', 'Undergraduate', 'Science', 'Fictional programme for team testing.', 16500.00, 'MYR', 'Fictional total for testing'),
(17, 4, 'DEMO-S02', 'Sample Science Programme 02', 'Undergraduate', 'Science', 'Fictional programme for team testing.', 17500.00, 'MYR', 'Fictional total for testing'),
(18, 4, 'DEMO-S03', 'Sample Science Programme 03', 'Undergraduate', 'Science', 'Fictional programme for team testing.', 18500.00, 'MYR', 'Fictional total for testing'),
(19, 4, 'DEMO-S04', 'Sample Science Programme 04', 'Postgraduate', 'Science', 'Fictional programme for team testing.', 19500.00, 'MYR', 'Fictional total for testing'),
(20, 4, 'DEMO-S05', 'Sample Science Programme 05', 'Postgraduate', 'Science', 'Fictional programme for team testing.', 20500.00, 'MYR', 'Fictional total for testing');

INSERT INTO requirement (programme_id, label, description)
SELECT id, 'Sample entry requirement',
       'Fictional requirement for testing only. Replace with team-reviewed sample content.'
FROM programme WHERE id BETWEEN 1 AND 20;

COMMIT;
