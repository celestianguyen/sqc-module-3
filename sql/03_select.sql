use primary_school_management;

-- a. list all information of all teachers
select *
from teacher;

-- b. list student name, gender and parent name
select s.name,
       s.gender,
       s.parent_name
from student s;

-- c. list all information of all classes
select *
from class;

