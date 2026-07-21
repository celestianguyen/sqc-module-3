use primary_school_management;

-- a. list student and class information
select s.id,s.name,s.gender,s.class_id,c.name,c.homeroom_teacher_id from student s
inner join class c on s.class_id = c.id;

-- b. list student and study result information
select s.id, s.name,sr.semester,sr.subject_id,sr.midterm_score,sr.final_score
from student s inner join study_result sr on s.id = sr.student_id;

-- c. list teacher and subject assignment information
select t.id,t.name,sa.class_id,sa.subject_id,sa.semester from teacher t
inner join subject_assignment sa
 on t.id = sa.teacher_id;