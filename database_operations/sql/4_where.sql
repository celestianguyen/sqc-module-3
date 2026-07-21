use primary_school_management;

-- a. list all male students
select *
from student
where gender = 'Male';

-- b. list students without parent names
select name,gender,address from student where parent_name is null;

-- c. list classes without homeroom teachers
select * from class
where homeroom_teacher_id is null;

-- d. list students without classes
select * from student where class_id is null;

-- e.list female students living in Seattle
select * from student
where gender = 'Female' and address like '%Seattle%';

-- f. list male students living in Houstonor female students living in Seattle
select * from student where (gender = 'Male' and address like '%Houston%') or (gender = 'Female' and address like '%Seattle%');

-- g. list male students without parent names or female students without classes
select * from student
where (gender = 'Male' and parent_name is null)
   or (gender = 'Female' and class_id is null);

-- h. list male students without classes or without parent names
select * from student where gender = 'Male' and (class_id is null or parent_name is null);

-- i. list subject ids taught in Semester 2
select distinct subject_id from subject_assignment where semester = 'Semester 2';