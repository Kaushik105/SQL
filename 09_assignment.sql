CREATE DATABASE IF NOT EXISTS assignment_09;

USE assignment_09;

-- A
CREATE TABLE TRAIN (
  Train_No INT PRIMARY KEY,
  Train_Name VARCHAR(100),
  Source VARCHAR(50),
  Destination VARCHAR(50),
  Departure_Time TIME,
  Arrival_Time TIME,
  Fare INT CHECK (Fare > 0)
);

CREATE TABLE RESERVATION (
  PNR_No VARCHAR(20) PRIMARY KEY,
  Passenger_Name VARCHAR(100),
  Age INT CHECK (Age > 0),
  Gender VARCHAR(1),
  Train_No INT,
  Journey_Date DATE,
  Seat_No VARCHAR(10),
  Booking_Status VARCHAR(20),
  FOREIGN KEY (Train_No) REFERENCES TRAIN(Train_No)
);

INSERT INTO
  TRAIN
VALUES
  (
    12951,
    'Rajdhani Exp',
    'Delhi',
    'Mumbai',
    '16:30:00',
    '08:30:00',
    2200
  ),
  (
    12952,
    'August Kranti',
    'Delhi',
    'Mumbai',
    '17:15:00',
    '10:00:00',
    1800
  ),
  (
    12953,
    'Paschim Exp',
    'Delhi',
    'Mumbai',
    '11:00:00',
    '06:30:00',
    1200
  ),
  (
    12954,
    'Golden Temple',
    'Mumbai',
    'Delhi',
    '18:45:00',
    '12:00:00',
    1600
  ),
  (
    12955,
    'Duronto Exp',
    'Delhi',
    'Pune',
    '22:00:00',
    '18:00:00',
    1900
  ),
  (
    12956,
    'Deccan Exp',
    'Pune',
    'Goa',
    '07:00:00',
    '17:30:00',
    900
  ),
  (
    12957,
    'Shatabdi Exp',
    'Chennai',
    'Bengaluru',
    '06:00:00',
    '11:00:00',
    800
  ),
  (
    12958,
    'Janata Exp',
    'Kolkata',
    'Patna',
    '08:15:00',
    '16:45:00',
    600
  ),
  (
    12959,
    'Pink City Exp',
    'Jaipur',
    'Agra',
    '07:30:00',
    '11:30:00',
    500
  ),
  (
    12960,
    'Vande Bharat',
    'Ahmedabad',
    'Surat',
    '06:45:00',
    '09:30:00',
    700
  );

INSERT INTO
  RESERVATION
VALUES
  (
    'PNR101',
    'Ramesh',
    62,
    'M',
    12951,
    '2025-04-10',
    'A1-12',
    'Confirmed'
  ),
  (
    'PNR102',
    'Sita',
    50,
    'F',
    12951,
    '2025-04-10',
    'A1-14',
    'Confirmed'
  ),
  (
    'PNR103',
    'Mohan',
    65,
    'M',
    12951,
    '2025-04-10',
    NULL,
    'Waiting'
  ),
  (
    'PNR104',
    'Geeta',
    55,
    'F',
    12951,
    '2025-04-10',
    'B2-08',
    'Cancelled'
  ),
  (
    'PNR105',
    'Aarav',
    28,
    'M',
    12952,
    '2025-04-12',
    'S1-22',
    'Confirmed'
  ),
  (
    'PNR106',
    'Riya',
    34,
    'F',
    12952,
    '2025-04-12',
    NULL,
    'Waiting'
  ),
  (
    'PNR107',
    'Kabir',
    58,
    'M',
    12955,
    '2025-04-15',
    'B1-05',
    'Confirmed'
  ),
  (
    'PNR108',
    'Neha',
    41,
    'F',
    12955,
    '2025-04-15',
    'B1-09',
    'Cancelled'
  ),
  (
    'PNR109',
    'Rohan',
    25,
    'M',
    12956,
    '2025-04-18',
    NULL,
    'Waiting'
  ),
  (
    'PNR110',
    'Meera',
    45,
    'F',
    12957,
    '2025-04-20',
    'C1-11',
    'Confirmed'
  );

-- B
SELECT
  *
FROM
  TRAIN
WHERE
  Source = 'Chennai'
  AND Destination = 'Bengaluru';

-- C
SELECT
  *
FROM
  RESERVATION
WHERE
  Booking_Status = 'Confirmed'
  AND Age > 50;

-- D
SELECT
  R.Passenger_Name,
  T.Train_Name,
  T.Source,
  T.Destination,
  T.Fare
FROM
  RESERVATION AS R
  INNER JOIN TRAIN AS T ON R.Train_No = T.Train_No;

-- E
SELECT
  R.Booking_Status,
  T.Train_No,
  T.Train_Name,
  COUNT(*)
FROM
  RESERVATION AS R
  INNER JOIN TRAIN AS T ON R.Train_No = T.Train_No
GROUP BY R.Booking_Status, R.Train_No;

-- E (Alternative: Pivot / Wide format showing 0s for all trains)
SELECT
  T.Train_No,
  T.Train_Name,
  SUM(CASE WHEN R.Booking_Status = 'Confirmed' THEN 1 ELSE 0 END) AS Confirmed,
  SUM(CASE WHEN R.Booking_Status = 'Waiting' THEN 1 ELSE 0 END) AS Waiting,
  SUM(CASE WHEN R.Booking_Status = 'Cancelled' THEN 1 ELSE 0 END) AS Cancelled
FROM
  TRAIN AS T
  LEFT JOIN RESERVATION AS R ON T.Train_No = R.Train_No
GROUP BY
  T.Train_No,
  T.Train_Name;
