use primary_school_management;

-- a. list student, class and homeroom teacher information
select s.id,s.name,s.gender,s.class_id,c.name,c.school_year,c.homeroom_teacher_id,t.name from student s
inner join class c on s.class_id = c.id
inner join teacher t on c.homeroom_teacher_id = t.id;


-- b. list student, subject and score information
select s.id,s.name,sr.semester,sr.subject_id,su.name,sr.midterm_score,sr.final_score from study_result sr
inner join student s on sr.student_id = s.id
inner join subject su on sr.subject_id = su.id;


-- c. list student, subject, score, class and assigned teacher information
select s.id,s.name, sr.semester, sr.subject_id, su.name,sr.midterm_score,sr.final_score,s.class_id,sa.teacher_id,t.name
from study_result sr
inner join student s on sr.student_id = s.id
inner join subject su on sr.subject_id = su.id
inner join subject_assignment sa
on s.class_id = sa.class_id
and sr.subject_id = sa.subject_id
and sr.semester = sa.semester
inner join teacher t on sa.teacher_id = t.id;


-- d. list full student, class, homeroom teacher, subject, score and assigned teacher information
select s.id,s.name,s.gender,s.parent_name,s.address,s.class_id,c.name as class_name,c.school_year,c.homeroom_teacher_id,ht.name as homeroom_teacher_name,sr.semester,sr.subject_id,su.name as subject_name,sr.midterm_score,sr.final_score,sr.final_exam_datetime,sa.teacher_id, at.name as assigned_teacher_name
from study_result sr
inner join student s on sr.student_id = s.id
inner join class c on s.class_id = c.id
inner join teacher ht on c.homeroom_teacher_id = ht.id
inner join subject su on sr.subject_id = su.id
inner join subject_assignment sa
on s.class_id = sa.class_id
and sr.subject_id = sa.subject_id
and sr.semester = sa.semester
inner join teacher at on sa.teacher_id = at.id;


-- e. list female students whose midterm or final score is at least 9
select s.id,s.name, sr.semester,sr.subject_id,su.name,sr.midterm_score,sr.final_score
from study_result sr
inner join student s on sr.student_id = s.id
inner join subject su on sr.subject_id = su.id
where s.gender = 'Female'
and (sr.midterm_score >= 9 or sr.final_score >= 9);


-- f. list subjects where the assigned teacher is also the homeroom teacher
select sr.subject_id,su.name,s.class_id,sr.semester,sa.teacher_id,t.name
from study_result sr
inner join student s on sr.student_id = s.id
inner join class c on s.class_id = c.id
inner join subject su on sr.subject_id = su.id
inner join subject_assignment sa
on s.class_id = sa.class_id
and sr.subject_id = sa.subject_id
and sr.semester = sa.semester
inner join teacher t on sa.teacher_id = t.id
where sa.teacher_id = c.homeroom_teacher_id;


-- g. list subjects that had final exams in 2023
select sr.subject_id, s.class_id, sr.semester
from study_result sr
inner join student s on sr.student_id = s.id
where year(sr.final_exam_datetime) = 2023;


-- h. list subjects that had exams in August 2023
select sr.subject_id,s.class_id, sr.semester
from study_result sr
inner join student s on sr.student_id = s.id
where year(sr.final_exam_datetime) = 2023
and month(sr.final_exam_datetime) = 8;


-- i. list subjects that had exams before August 20, 2023
select sr.subject_id, s.class_id, sr.semester
from study_result sr
inner join student s on sr.student_id = s.id
where sr.final_exam_datetime < '2023-08-20';


-- j. list subjects that had exams exactly 1 week before August 20, 2023
select sr.subject_id, s.class_id, sr.semester
from study_result sr
inner join student s on sr.student_id = s.id
where datediff('2023-08-20', sr.final_exam_datetime) = 7;


-- k. list subjects that had exams exactly 21 days after August 20, 2023
select sr.subject_id, s.class_id, sr.semester
from study_result sr
inner join student s on sr.student_id = s.id
where datediff(sr.final_exam_datetime, '2023-08-20') = 21;


-- l. list subjects that had exams from August 10 to August 20, 2023
select sr.subject_id, s.class_id, sr.semester
from study_result sr
inner join student s on sr.student_id = s.id
where sr.final_exam_datetime >= '2023-08-10'
and sr.final_exam_datetime < '2023-08-21';


-- m. list subjects that had exams from 10:00 on August 10 to 20:30 on August 20, 2023
select sr.subject_id, s.class_id, sr.semester
from study_result sr
inner join student s on sr.student_id = s.id
where sr.final_exam_datetime >= '2023-08-10 10:00:00'
and sr.final_exam_datetime <= '2023-08-20 20:30:00';
