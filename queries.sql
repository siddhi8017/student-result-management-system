SELECT * FROM students;
SELECT * FROM subjects;
SELECT * FROM marks;
SELECT * FROM attendance;

show tables;

select student_id , avg(marks) as average_marks 
from marks 
group by student_id;

select s.name, avg(m.marks) as average_marks 
from marks m 
join students s on m.student_id = s.student_id 
group by s.name;

select case when marks >= 40 then 'Pass' else "Fail" end as resullt, count(*) as total_students 
from marks 
group by resullt;

select s.name, sum(m.marks) as total_marks 
from students s 
join marks m on s.student_id = m.student_id 
group by s.name 
order by total_marks desc limit 10;

select sub.subject_name, avg(m.marks) as average_marks 
from subjects sub 
join marks m on sub.subject_id = m.subject_id 
group by sub.subject_name 
order by average_marks desc;

select s.department, avg (m.marks) as average_marks 
from marks m join students s on m.student_id = s.student_id 
group by s.department 
having avg(m.marks)>65;

select s.student_id,s.name, avg(m.marks) as avg_marks 
from students s join marks m on s.student_id = m.student_id
group by s.student_id,s.name
having avg(m.marks) > (select avg(marks) from marks);

select s.subject_name, avg(m.marks) as avg_marks 
from subjects s join marks m on s.subject_id = m.subject_id 
group by s.subject_name 
order by avg_marks asc limit 1;

select s.name, avg(m.marks) as avg_marks, case when avg(m.marks) >= 75 then 'Distinction'
when avg(m.marks) >= 60 then 'First Class'
when avg(m.marks) >= 60 then 'Pass' else 'Fail' end as grade 
from students s 
join marks m on s.student_id = m.student_id 
group by s.student_id,s.name 
order by grade;

SELECT 
    student_name,
    student_id,
    avg_marks,
    RANK() OVER (ORDER BY avg_marks DESC) AS student_rank
FROM (
    SELECT 
        s.student_id,
        s.name AS student_name,
        AVG(m.marks) AS avg_marks
    FROM students s
    JOIN marks m 
        ON s.student_id = m.student_id
    GROUP BY s.student_id, s.name
) AS student_avg;

SELECT 
    s.student_id,
    s.name,
    AVG(m.marks) AS avg_marks,
    AVG(a.attendance_percentage) AS avg_attendance
FROM students s
JOIN marks m 
    ON s.student_id = m.student_id
JOIN attendance a 
    ON s.student_id = a.student_id
GROUP BY s.student_id, s.name
HAVING 
    AVG(a.attendance_percentage) < 75
    AND AVG(m.marks) > (
        SELECT AVG(marks) FROM marks
    );
    SELECT * FROM students;
SELECT * FROM subjects;
SELECT * FROM marks;
SELECT * FROM attendance;

show tables;

select student_id , avg(marks) as average_marks 
from marks 
group by student_id;

select s.name, avg(m.marks) as average_marks 
from marks m 
join students s on m.student_id = s.student_id 
group by s.name;

select case when marks >= 40 then 'Pass' else "Fail" end as resullt, count(*) as total_students 
from marks 
group by resullt;

select s.name, sum(m.marks) as total_marks 
from students s 
join marks m on s.student_id = m.student_id 
group by s.name 
order by total_marks desc limit 10;

select sub.subject_name, avg(m.marks) as average_marks 
from subjects sub 
join marks m on sub.subject_id = m.subject_id 
group by sub.subject_name 
order by average_marks desc;

select s.department, avg (m.marks) as average_marks 
from marks m join students s on m.student_id = s.student_id 
group by s.department 
having avg(m.marks)>65;

select s.student_id,s.name, avg(m.marks) as avg_marks 
from students s join marks m on s.student_id = m.student_id
group by s.student_id,s.name
having avg(m.marks) > (select avg(marks) from marks);

select s.subject_name, avg(m.marks) as avg_marks 
from subjects s join marks m on s.subject_id = m.subject_id 
group by s.subject_name 
order by avg_marks asc limit 1;

select s.name, avg(m.marks) as avg_marks, case when avg(m.marks) >= 75 then 'Distinction'
when avg(m.marks) >= 60 then 'First Class'
when avg(m.marks) >= 60 then 'Pass' else 'Fail' end as grade 
from students s 
join marks m on s.student_id = m.student_id 
group by s.student_id,s.name 
order by grade;

SELECT 
    student_name,
    student_id,
    avg_marks,
    RANK() OVER (ORDER BY avg_marks DESC) AS student_rank
FROM (
    SELECT 
        s.student_id,
        s.name AS student_name,
        AVG(m.marks) AS avg_marks
    FROM students s
    JOIN marks m 
        ON s.student_id = m.student_id
    GROUP BY s.student_id, s.name
) AS student_avg;

SELECT 
    s.student_id,
    s.name,
    AVG(m.marks) AS avg_marks,
    AVG(a.attendance_percentage) AS avg_attendance
FROM students s
JOIN marks m 
    ON s.student_id = m.student_id
JOIN attendance a 
    ON s.student_id = a.student_id
GROUP BY s.student_id, s.name
HAVING 
    AVG(a.attendance_percentage) < 75
    AND AVG(m.marks) > (
        SELECT AVG(marks) FROM marks
    );