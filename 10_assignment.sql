CREATE DATABASE IF NOT EXISTS assignment_10;

USE assignment_10;

-- A
CREATE TABLE STUDENT (
  Student_ID INT PRIMARY KEY,
  Student_Name VARCHAR(100),
  Department VARCHAR(50),
  Semester INT,
  Email VARCHAR(100)
);

CREATE TABLE COURSE (
  Course_ID VARCHAR(10) PRIMARY KEY,
  Course_Name VARCHAR(100),
  Course_Credit INT,
  Course_Type VARCHAR(30),
  Faculty_Name VARCHAR(100)
);

CREATE TABLE ENROLLMENT (
  Enrollment_ID INT PRIMARY KEY,
  Student_ID INT,
  Course_ID VARCHAR(10),
  Enrollment_Date DATE,
  Grade VARCHAR(5),
  FOREIGN KEY (Student_ID) REFERENCES STUDENT(Student_ID),
  FOREIGN KEY (Course_ID) REFERENCES COURSE(Course_ID)
);

-- B
INSERT INTO
  STUDENT
VALUES
  (1, 'Aarav', 'CS', 4, 'aarav@uni.edu'),
  (2, 'Riya', 'CS', 4, 'riya@uni.edu'),
  (3, 'Kabir', 'IT', 4, 'kabir@uni.edu'),
  (4, 'Neha', 'IT', 2, 'neha@uni.edu'),
  (5, 'Rohan', 'CS', 2, 'rohan@uni.edu'),
  (6, 'Meera', 'ECE', 6, 'meera@uni.edu'),
  (7, 'Arjun', 'ECE', 6, 'arjun@uni.edu'),
  (8, 'Ananya', 'ME', 4, 'ananya@uni.edu'),
  (9, 'Vikram', 'CE', 2, 'vikram@uni.edu'),
  (10, 'Priya', 'CS', 6, 'priya@uni.edu');

INSERT INTO
  COURSE
VALUES
  ('C101', 'DBMS', 4, 'Core', 'Dr. Mehta'),
  ('C102', 'OS', 4, 'Core', 'Dr. Rao'),
  ('C103', 'CN', 3, 'Core', 'Dr. Nair'),
  ('C104', 'AI', 3, 'Elective', 'Dr. Kapoor'),
  ('C105', 'ML', 3, 'Elective', 'Dr. Sen'),
  ('C106', 'Cloud', 3, 'Elective', 'Dr. Das'),
  ('C107', 'Web Dev', 3, 'Elective', 'Dr. Iyer'),
  ('C108', 'SQL Lab', 2, 'Lab', 'Dr. Mehta'),
  ('C109', 'OS Lab', 2, 'Lab', 'Dr. Rao'),
  ('C110', 'CN Lab', 2, 'Lab', 'Dr. Nair');

INSERT INTO
  ENROLLMENT
VALUES
  (1, 1, 'C101', '2025-01-10', 'A'),
  (2, 1, 'C102', '2025-01-10', 'A'),
  (3, 1, 'C103', '2025-01-11', 'B'),
  (4, 2, 'C101', '2025-01-10', 'A'),
  (5, 2, 'C102', '2025-01-11', 'B'),
  (6, 2, 'C103', '2025-01-12', 'A'),
  (7, 3, 'C101', '2025-01-12', 'B'),
  (8, 3, 'C102', '2025-01-13', 'C'),
  (9, 4, 'C101', '2025-01-14', 'B'),
  (10, 5, 'C104', '2025-01-15', 'A');

-- C
SELECT
  S.Student_Name,
  C.Course_Name
FROM
  ENROLLMENT AS E
  INNER JOIN STUDENT AS S ON E.Student_ID = S.Student_ID
  INNER JOIN COURSE AS C ON E.Course_ID = C.Course_ID;

-- D
SELECT
  C.*
FROM
  ENROLLMENT AS E
  INNER JOIN STUDENT AS S ON E.Student_ID = S.Student_ID
  INNER JOIN COURSE AS C ON E.Course_ID = C.Course_ID
GROUP BY
  C.Course_ID,
  C.Course_Name
HAVING
  COUNT(S.Student_ID) > 2;

-- E
SELECT
  S.*
FROM
  STUDENT AS S
WHERE
  NOT EXISTS (
    SELECT
      1
    FROM
      COURSE AS C
    WHERE
      C.Course_Type = 'Core'
      AND NOT EXISTS(
        SELECT
          1
        FROM
          ENROLLMENT AS E
        WHERE
          E.Student_ID = S.Student_ID
          and E.Course_ID = C.Course_ID
      )
  )