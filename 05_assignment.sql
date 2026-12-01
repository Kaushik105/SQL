CREATE DATABASE IF NOT EXISTS assignment_05;

USE assignment_05;

CREATE TABLE DOCTOR(
  Doctor_ID INT PRIMARY KEY,
  Doctor_Name VARCHAR(100),
  Specialization VARCHAR(50),
  Salary INT,
  Experience INT,
  Department VARCHAR(50)
);

CREATE TABLE PATIENT(
  Patient_ID INT PRIMARY KEY,
  Patient_Name VARCHAR(100),
  Age INT,
  Gender VARCHAR(1),
  Disease VARCHAR(100),
  Admission_Date DATE,
  Doctor_ID INT,
  Room_No INT,
  City VARCHAR(50),
  Foreign Key (Doctor_ID) REFERENCES DOCTOR(Doctor_ID)
);

INSERT INTO
  DOCTOR
VALUES
  (
    1,
    'Dr. Rao',
    'Cardiology',
    150000,
    12,
    'Cardiac'
  ),
  (
    2,
    'Dr. Mehta',
    'Endocrinology',
    140000,
    10,
    'Medicine'
  ),
  (3, 'Dr. Nair', 'Pulmonology', 130000, 9, 'Chest'),
  (4, 'Dr. Das', 'General', 110000, 6, 'OPD'),
  (5, 'Dr. Iyer', 'Neurology', 160000, 14, 'Neuro'),
  (
    6,
    'Dr. Verma',
    'Orthopedics',
    135000,
    8,
    'Ortho'
  ),
  (7, 'Dr. Sen', 'Pediatrics', 120000, 7, 'Child'),
  (8, 'Dr. Joshi', 'Dermatology', 115000, 5, 'Skin'),
  (9, 'Dr. Gill', 'ENT', 125000, 8, 'ENT'),
  (
    10,
    'Dr. Kapoor',
    'Oncology',
    170000,
    15,
    'Cancer'
  );

INSERT INTO
  PATIENT
VALUES
  (
    101,
    'Ramesh',
    55,
    'M',
    'Diabetes',
    '2025-01-05',
    2,
    201,
    'Pune'
  ),
  (
    102,
    'Sita',
    62,
    'F',
    'Heart Disease',
    '2025-01-08',
    1,
    101,
    'Mumbai'
  ),
  (
    103,
    'Mohan',
    68,
    'M',
    'Heart Disease',
    '2025-01-12',
    1,
    102,
    'Delhi'
  ),
  (
    104,
    'Geeta',
    55,
    'F',
    'Diabetes',
    '2025-01-15',
    2,
    202,
    'Pune'
  ),
  (
    105,
    'Aman',
    40,
    'M',
    'Diabetes',
    '2025-01-20',
    2,
    203,
    'Jaipur'
  ),
  (
    106,
    'Kavita',
    35,
    'F',
    'Heart Disease',
    '2025-02-01',
    1,
    103,
    'Surat'
  ),
  (
    107,
    'Arjun',
    52,
    'M',
    'Asthma',
    '2025-02-05',
    3,
    301,
    'Chennai'
  ),
  (
    108,
    'Neha',
    38,
    'F',
    'Asthma',
    '2025-02-10',
    3,
    302,
    'Noida'
  ),
  (
    109,
    'Rohan',
    22,
    'M',
    'Fever',
    '2025-02-14',
    4,
    401,
    'Bhopal'
  ),
  (
    110,
    'Priya',
    28,
    'F',
    'Fever',
    '2025-02-18',
    5,
    501,
    'Indore'
  );

-- B
SELECT
  *
FROM
  PATIENT
WHERE
  Age > 40
  AND Disease IN ('Diabetes', 'Heart Disease');

-- C
SELECT
  P.Patient_Name,
  D.Doctor_Name,
  D.Specialization
FROM
  PATIENT AS P
  INNER JOIN DOCTOR AS D ON P.Doctor_ID = D.Doctor_ID;

-- D
SELECT
  AVG(Age),
  Disease
FROM
  PATIENT
GROUP BY
  Disease;

-- E
SELECT
  D.Doctor_Name
FROM
  PATIENT AS P
  INNER JOIN DOCTOR AS D ON P.Doctor_ID = D.Doctor_ID
GROUP BY
  D.Doctor_ID
HAVING
  COUNT(P.Patient_ID) = (
    SELECT
      MAX(cnt)
    FROM
      (
        SELECT
          COUNT(Patient_ID) AS cnt
        FROM
          PATIENT
        GROUP BY
          Doctor_ID
      ) AS t
  );

SELECT
  D.Doctor_Name
FROM
  PATIENT AS P
  INNER JOIN DOCTOR AS D ON P.Doctor_ID = D.Doctor_ID
GROUP BY
  D.Doctor_ID
HAVING
  COUNT(P.Patient_ID) >= ALL (
    SELECT
      COUNT(Patient_ID) 
    FROM
      PATIENT
    GROUP BY
      Doctor_ID
  );