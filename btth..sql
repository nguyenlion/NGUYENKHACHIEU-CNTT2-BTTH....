create database edu_pro;
use edu_pro;

create table Teachers (
	teacher_id varchar(5) primary key,
    full_name varchar(50) not null,
    salary decimal(15,2) not null check(salary > 0)
);

create table Courses (
    course_id varchar(5) primary key,
    course_name varchar(50) not null,
    teacher_id varchar(5),
    foreign key (teacher_id) references Teachers(teacher_id),
    credits int not null check (credits > 0),
    tuition_fee decimal(15,2) not null check (tuition_fee > 0)
);

create table Students (
	student_id varchar(5) primary key,
    full_name varchar(50) not null,
    dob date not null,
    gender varchar(10)
);

create table Enrollments (
	enrollment_id int primary key auto_increment,
    student_id varchar(5) not null,
    course_id varchar(5) not null,
    foreign key (student_id) references Students(student_id),
    foreign key (course_id) references Courses(course_id),
    enroll_date date not null,
    score decimal(4,2)
);

INSERT INTO Teachers 
VALUES
('T001', 'Nguyen Van A', 15000000),
('T002', 'Tran Thi B', 18000000),
('T003', 'Le Van C', 17000000);

INSERT INTO Courses 
VALUES
('C001', 'Database', 'T001', 3, 1200000),
('C002', 'Web Development', 'T002', 3, 1300000),
('C003', 'IT', 'T001', 4, 1500000),
('C004', 'Operating Systems', 'T003', 3, 1400000),
('C005', 'Networking', 'T002', 2, 1000000),
('C006', 'AI Basics', NULL, 3, 1600000); -- chưa phân công GV

INSERT INTO Students 
VALUES
('S001', 'Nguyen Van 1', '2003-01-01', 'Male'),
('S002', 'Nguyen Van 2', '2003-02-02', 'Male'),
('S003', 'Nguyen Van 3', '2003-03-03', 'Female'),
('S004', 'Nguyen Van 4', '2003-04-04', 'Female'),
('S005', 'Nguyen Van 5', '2003-05-05', 'Male'),
('S006', 'Nguyen Van 6', '2003-06-06', 'Female'),
('S007', 'Nguyen Van 7', '2003-07-07', 'Male'),
('S008', 'Nguyen Van 8', '2003-08-08', 'Female'),
('S009', 'Nguyen Van 9', '2003-09-09', 'Male'),
('S010', 'Nguyen Van 10', '2003-10-10', 'Female');

INSERT INTO Enrollments (student_id, course_id, enroll_date, score) 
VALUES
('S001', 'C001', '2025-01-10', 8.5),
('S002', 'C001', '2025-01-11', 7.0),
('S003', 'C002', '2025-01-12', 9.0),
('S004', 'C002', '2025-01-13', 6.5),
('S005', 'C003', '2025-01-14', 8.0),
('S006', 'C003', '2025-01-15', 7.5),
('S007', 'C004', '2025-01-16', 6.0),
('S008', 'C004', '2025-01-17', 9.5),
('S009', 'C005', '2025-01-18', 7.8),
('S010', 'C005', '2025-01-19', 8.2),
('S001', 'C006', '2025-01-20', 7.0),
('S002', 'C006', '2025-01-21', 8.8),
('S003', 'C001', '2025-01-22', 6.9),
-- 2 lượt chưa có điểm
('S004', 'C003', '2025-01-23', NULL),
('S005', 'C004', '2025-01-24', NULL);

SELECT t.full_name, COUNT(c.course_id) AS course_quantity
FROM Teachers t
JOIN Courses c ON c.teacher_id = t.teacher_id
GROUP BY c.teacher_id;

SELECT c.course_id, c.course_name, c.tuition_fee, COUNT(e.enrollment_id) AS student_quantity, COUNT(e.enrollment_id) * c.tuition_fee AS revenue
FROM Courses c
JOIN Enrollments e ON e.course_id = c.course_id
GROUP BY c.course_id, c.course_name, c.tuition_fee;

SELECT s.full_name, COUNT(e.course_id) AS course_quantity
FROM Students s
JOIN Enrollments e  ON e.student_id = s.student_id
GROUP BY s.student_id, s.full_name
HAVING COUNT(e.course_id) >= 3;

SELECT c.course_id, c.course_name, AVG(e.score) AS average_score
FROM Courses c
JOIN Enrollments e ON e.course_id = c.course_id
WHERE e.score IS NOT NULL
GROUP BY c.course_id, c.course_name
HAVING AVG(e.score) < 5.0;