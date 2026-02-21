INSERT INTO students VALUES
(101,'Amit','CSE',2),
(102,'Neha','CSE',2),
(103,'Rahul','IT',3),
(104,'Priya','IT',3),
(105,'Sneha','ECE',1);

INSERT INTO subjects VALUES
(1,'DBMS','CSE'),
(2,'Operating Systems','CSE'),
(3,'Data Structures','IT'),
(4,'Computer Networks','IT'),
(5,'Digital Electronics','ECE');

INSERT INTO marks (mark_id, student_id, subject_id, marks) VALUES
(1, 101, 1, 78),
(2, 101, 2, 82),
(3, 102, 1, 65),
(4, 102, 2, 35),
(5, 103, 3, 88),
(6, 103, 4, 91),
(7, 104, 3, 55),
(8, 104, 4, 60),
(9, 105, 5, 72);
INSERT INTO attendance (attendance_id, student_id, attendance_percentage) VALUES
(1, 101, 85.50),
(2, 102, 70.00),
(3, 103, 92.75),
(4, 104, 68.00),
(5, 105, 80.25);
