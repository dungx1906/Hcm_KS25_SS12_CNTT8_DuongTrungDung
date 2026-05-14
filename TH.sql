CREATE DATABASE StudentDB;
USE StudentDB;

-- 1. Bảng Khoa
CREATE TABLE Department (
    DeptID VARCHAR(5) PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL
);

-- 2. Bảng SinhVien
CREATE TABLE Student (
    StudentID VARCHAR(6) PRIMARY KEY,
    FullName VARCHAR(50),
    Gender VARCHAR(10),
    BirthDate DATE,
    DeptID VARCHAR(5),
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

-- 3. Bảng MonHoc
CREATE TABLE Course (
    CourseID VARCHAR(6) PRIMARY KEY,
    CourseName VARCHAR(50),
    Credits INT
);

-- 4. Bảng DangKy
CREATE TABLE Enrollment (
    StudentID VARCHAR(6),
    CourseID VARCHAR(6),
    Score DECIMAL(4,2), 
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

-- Chèn dữ liệu mẫu
INSERT INTO Department VALUES
('IT','Information Technology'),
('BA','Business Administration'),
('ACC','Accounting');

INSERT INTO Student VALUES
('S00001','Nguyen An','Male','2003-05-10','IT'),
('S00002','Tran Binh','Male','2003-06-15','IT'),
('S00003','Le Hoa','Female','2003-08-20','BA'),
('S00004','Pham Minh','Male','2002-12-12','ACC'),
('S00005','Vo Lan','Female','2003-03-01','IT'),
('S00006','Do Hung','Male','2002-11-11','BA'),
('S00007','Nguyen Mai','Female','2003-07-07','ACC'),
('S00008','Tran Phuc','Male','2003-09-09','IT');


INSERT INTO Course VALUES
('S00001','Information Technology',7),
('S00002','Information Technology',8),
('S00003','Business Administration',5),
('S00004','Accounting',3),
('S00005','Information Technology',6);


-- CAU 1

CREATE OR REPLACE VIEW ViewStudentBasic AS
	SELECT 
    hs.FullName,
    hs.StudentID,
    khoa.DeptName
    FROM  Student hs
    JOIN Department khoa ON hs.DeptID = khoa.DeptID;
    
    SELECT * FROM ViewStudentBasic;

-- CAU 2

CREATE INDEX idxFullName ON Student(FullName);

-- CAU 3

DELIMITER //

CREATE PROCEDURE GetStudentsIT () 
	BEGIN
		SELECT 
        hs.FullName,
		hs.StudentID,
		khoa.DeptName
		FROM  Student hs
        JOIN Department khoa ON hs.DeptID = khoa.DeptID
        WHERE DeptName = 'Information Technology';
	END //
    
DELIMITER ;

CALL GetStudentsIT();

-- CAU 4

CREATE OR REPLACE VIEW ViewStudentCountByDept  AS
	SELECT 
    khoa.DeptName,
    COUNT(hs.StudentID) AS TotalStudents
    FROM Department khoa
    LEFT JOIN Student hs ON khoa.DeptID = hs.DeptID
    GROUP BY khoa.DeptID;
    
    SELECT * FROM ViewStudentCountByDept
    WHERE TotalStudents = (SELECT MAX(TotalStudents) FROM ViewStudentCountByDept);
    
    -- CAU 5
    
DELIMITER //
    
CREATE PROCEDURE GetTopScoreStudent (IN varCourseID VARCHAR(6) )

BEGIN

	SELECT Score

