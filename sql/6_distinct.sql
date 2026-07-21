use primary_school_management;

-- a. list all student names without duplicates
select distinct name from student;

-- b. list class ids that already have students
select distinct class_id from student
where class_id is not null;

-- c. list subject ids that already have at least one assigned teacher
select distinct subject_id from subject_assignment;

-- d. list subject ids that already had at least one exam
select distinct subject_id from study_result;

-- e. list teacher ids of teachers who have been homeroom teachers
select distinct homeroom_teacher_id from class
where homeroom_teacher_id is not null;