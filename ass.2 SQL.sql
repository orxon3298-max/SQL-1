CREATE DATABASE StudentGrades;

use StudentGrades;


CREATE TABLE Student_Grades (
    RecordID INT PRIMARY KEY,
    StudentID VARCHAR(10),
    CourseID VARCHAR(10),
    Department VARCHAR(10),
    ExamDate DATE,
    Grade INT
);


-- Q1
SELECT COUNT(*) AS total_records
FROM student_grades;

-- Q2
select ROUND(AVG(CAST(Grade AS FLOAT)), 2) AS avg_grade
FROM student_grades;

-- Q3
select MAX(Grade) AS highest_grade
FROM student_grades;

-- Q4
select MIN(Grade) 
AS lowest_grade
FROM student_grades;

-- Q5
SELECT COUNT(DISTINCT StudentID) AS distinct_students
FROM student_grades;

-- Q6
SELECT CourseID, ROUND(AVG(CAST(Grade AS FLOAT)), 2) AS avg_grade
FROM student_grades
GROUP BY CourseID;

-- Q7
SELECT Department, COUNT(DISTINCT StudentID) AS num_students
FROM student_grades
GROUP BY Department;

-- Q8
SELECT CourseID, MAX(Grade) AS max_grade
FROM student_grades
GROUP BY CourseID;

-- Q9
SELECT Department, MIN(Grade) AS min_grade
FROM student_grades
GROUP BY Department;

-- Q10
SELECT StudentID, COUNT(DISTINCT CourseID) AS num_courses
FROM student_grades
GROUP BY StudentID;

-- Q11
SELECT CourseID, ROUND(AVG(CAST(Grade AS FLOAT)), 2) AS avg_grade
FROM student_grades
GROUP BY CourseID
HAVING AVG(CAST(Grade AS FLOAT)) > 75;


-- Q12
SELECT StudentID, COUNT(DISTINCT CourseID) AS num_courses
FROM student_grades
GROUP BY StudentID
HAVING COUNT(DISTINCT CourseID) > 3;

-- Q13
SELECT Department, ROUND(AVG(CAST(Grade AS FLOAT)), 2) AS avg_grade
FROM student_grades
GROUP BY Department
HAVING AVG(CAST(Grade AS FLOAT)) < 65;


-- Q14
SELECT StudentID, MAX(Grade) AS max_grade
FROM student_grades
GROUP BY StudentID
HAVING MAX(Grade) = 100;

-- Q15
SELECT CourseID, COUNT(DISTINCT StudentID) AS num_students
FROM student_grades
GROUP BY CourseID
HAVING COUNT(DISTINCT StudentID) >= 20;


-- Q16
SELECT StudentID,
COUNT(DISTINCT CourseID)            
AS num_courses,
ROUND(AVG(CAST(Grade AS FLOAT)), 2) 
AS avg_grade
FROM student_grades
GROUP BY StudentID
HAVING COUNT(DISTINCT CourseID) >= 4
AND AVG(CAST(Grade AS FLOAT)) > 80;

-- Q17
SELECT Department,MAX(Grade)
AS max_grade,
ROUND(AVG(CAST(Grade AS FLOAT)), 2)
AS avg_grade
FROM student_grades
GROUP BY Department
HAVING MAX(Grade) >= 2 * AVG(CAST(Grade AS FLOAT));

-- Q18
SELECT CourseID, ROUND(AVG(CAST(Grade AS FLOAT)), 2)
AS avg_grade
FROM student_grades
GROUP BY CourseID
HAVING AVG(CAST(Grade AS FLOAT)) > (SELECT AVG(CAST(Grade AS FLOAT))
FROM student_grades);

-- Q19
SELECT StudentID, MIN(Grade) AS min_grade
FROM student_grades
GROUP BY StudentID
HAVING MIN(Grade) > 70;


-- Q 20
SELECT StudentID, MIN(Grade) AS min_grade
FROM student_grades
GROUP BY StudentID
HAVING MIN(Grade) > 70;