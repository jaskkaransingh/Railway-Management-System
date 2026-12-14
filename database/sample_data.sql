USE railway_reservation;

INSERT INTO trains (train_number, train_name, source, destination)
VALUES
('12951', 'Mumbai Rajdhani', 'New Delhi', 'Mumbai'),
('12002', 'Shatabdi Express', 'New Delhi', 'Bhopal'),
('12301', 'Howrah Rajdhani', 'Howrah', 'New Delhi'),
('12627', 'Karnataka Express', 'New Delhi', 'Bangalore'),
('12424', 'Dibrugarh Rajdhani', 'New Delhi', 'Dibrugarh');

INSERT INTO schedules (train_id, journey_date, departure_time, arrival_time)
VALUES
(1, '2026-12-01', '16:55:00', '08:35:00'),
(2, '2026-12-01', '06:00:00', '14:25:00'),
(3, '2026-12-01', '16:50:00', '10:00:00'),
(4, '2026-12-01', '20:20:00', '06:40:00'),
(5, '2026-12-01', '16:25:00', '07:00:00');

INSERT INTO seats (schedule_id, seat_number, seat_class, status)
VALUES
(1, 'A1', 'AC', 'AVAILABLE'),
(1, 'A2', 'AC', 'AVAILABLE'),
(1, 'A3', 'AC', 'AVAILABLE'),
(1, 'A4', 'AC', 'AVAILABLE'),
(1, 'B1', 'SLEEPER', 'AVAILABLE'),
(1, 'B2', 'SLEEPER', 'AVAILABLE'),
(1, 'B3', 'SLEEPER', 'AVAILABLE'),
(1, 'B4', 'SLEEPER', 'AVAILABLE');

SELECT seat_id, seat_number, seat_class, status
FROM seats
WHERE schedule_id = 1;

SHOW CREATE TABLE booking_passengers;
SELECT
    CONSTRAINT_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'railway_reservation'
  AND TABLE_NAME = 'booking_passengers'
  AND COLUMN_NAME = 'seat_id'
  AND REFERENCED_TABLE_NAME IS NOT NULL;
  
INSERT INTO seats (schedule_id, seat_number, seat_class, status)
VALUES
(6, 'A1', 'AC', 'AVAILABLE'),
(6, 'A2', 'AC', 'AVAILABLE'),
(6, 'A3', 'AC', 'AVAILABLE'),
(6, 'A4', 'AC', 'AVAILABLE'),
(6, 'B1', 'SLEEPER', 'AVAILABLE'),
(6, 'B2', 'SLEEPER', 'AVAILABLE'),
(6, 'B3', 'SLEEPER', 'AVAILABLE'),
(6, 'B4', 'SLEEPER', 'AVAILABLE');

select * from payments;