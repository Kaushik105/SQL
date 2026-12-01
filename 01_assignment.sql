CREATE DATABASE IF NOT EXISTS assignment_01;
use assignment_01;

CREATE TABLE DEPARTMENT (
	Dept_ID INT PRIMARY KEY,
	Dept_Name VARCHAR(100),
	HOD_Name VARCHAR(100),
	Building VARCHAR(50),
	Total_Faculty INT
);

CREATE TABLE STUDENT (
	Student_ID INT PRIMARY KEY,
	Student_Name VARCHAR(100),
	Gender CHAR(1),
	Date_of_Birth DATE,
	Dept_ID INT,
	Semester INT,
	City VARCHAR(50),
	Phone VARCHAR(10),
	Email VARCHAR(100),
	Admission_Year INT,
	Marks INT,
	FOREIGN KEY (Dept_ID) REFERENCES DEPARTMENT (Dept_ID)
);

INSERT INTO
	DEPARTMENT
VALUES
	(
		101,
		'Computer Science',
		'Dr. Mehta',
		'Block A',
		18
	),
	(
		102,
		'Data Science',
		'Dr. Rao',
		'Block A',
		14
	),
	(
		103,
		'Electronics',
		'Dr. Nair',
		'Block B',
		16
	),
	(
		104,
		'Mechanical',
		'Dr. Joshi',
		'Block C',
		20
	),
	(
		105,
		'Civil',
		'Dr. Sharma',
		'Block D',
		12
	),
	(
		106,
		'Electrical',
		'Dr. Verma',
		'Block B',
		15
	),
	(
		107,
		'Maths',
		'Dr. Iyer',
		'Block E',
		10
	),
	(
		108,
		'Physics',
		'Dr. Sen',
		'Block E',
		9
	),
	(
		109,
		'Chemistry',
		'Dr. Das',
		'Block F',
		11
	),
	(
		110,
		'AI',
		'Dr. Kapoor',
		'Block F',
		13
	);

INSERT INTO
	STUDENT
VALUES
	(
		1,
		'Aarav Patel',
		'M',
		'2004-03-15',
		101,
		4,
		'Pune',
		'9876543210',
		'aarav@uni.edu',
		2024,
		85
	),
	(
		2,
		'Priya Nair',
		'F',
		'2003-11-22',
		101,
		6,
		'Kochi',
		'9823456781',
		'priya@uni.edu',
		2023,
		72
	),
	(
		3,
		'Rohan Das',
		'M',
		'2005-01-09',
		101,
		2,
		'Delhi',
		'9811223344',
		'rohan@uni.edu',
		2025,
		55
	),
	(
		4,
		'Sneha Roy',
		'F',
		'2004-07-19',
		101,
		4,
		'Pune',
		'9765432109',
		'sneha@uni.edu',
		2024,
		92
	),
	(
		5,
		'Karan Gill',
		'M',
		'2004-05-30',
		102,
		4,
		'Delhi',
		'9898765432',
		'karan@uni.edu',
		2024,
		60
	),
	(
		6,
		'Meera Iyer',
		'F',
		'2003-09-12',
		102,
		6,
		'Chennai',
		'9845012345',
		'meera@uni.edu',
		2023,
		78
	),
	(
		7,
		'Vikash Singh',
		'M',
		'2005-02-14',
		102,
		2,
		'Jaipur',
		'9789012345',
		'vikash@uni.edu',
		2025,
		87
	),
	(
		8,
		'Anjali Verma',
		'F',
		'2004-08-25',
		103,
		4,
		'Lucknow',
		'9911223355',
		'anjali@uni.edu',
		2024,
		68
	),
	(
		9,
		'Sid Menon',
		'M',
		'2003-12-03',
		103,
		6,
		'Bhopal',
		'9833445566',
		'sid@uni.edu',
		2023,
		48
	),
	(
		10,
		'Neha Gupta',
		'F',
		'2003-10-11',
		104,
		6,
		'Indore',
		'9755667788',
		'neha@uni.edu',
		2023,
		95
	);

-- B
SELECT
	S.*
FROM
	STUDENT AS S
	INNER JOIN DEPARTMENT AS D ON S.Dept_ID = D.Dept_ID
WHERE
	D.Dept_Name = 'Computer Science';

-- C
SELECT
	*
FROM
	STUDENT
WHERE
	Marks >= 60
	AND Marks <= 85
ORDER BY
	Marks DESC;

-- D
SELECT
	MAX(Marks) AS Max_Marks,
	MIN(Marks) AS Min_Marks,
	AVG(Marks) AS Avg_Marks,
	SUM(Marks) AS Total_Marks
FROM
	STUDENT;

-- E
SELECT
	D.Dept_Name,
	COUNT(*) AS Student_Count,
	AVG(S.Marks) AS Avg_Marks
FROM
	STUDENT AS S
	INNER JOIN DEPARTMENT AS D ON S.Dept_ID = D.Dept_ID
GROUP BY
	D.Dept_ID,
	D.Dept_Name
HAVING COUNT(*) > 2;