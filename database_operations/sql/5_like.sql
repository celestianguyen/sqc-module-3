use primary_school_management;

-- a. list students whose names start with John
select * from student where name like 'John%';

-- b. list students whose names end with Brown
select * from student where name like '%Brown';

-- c. list students whose names contain Smith
select * from student where name like '%Smith%';

-- d. list students whose names contain Smith in the middle
select * from student
where name like '%Smith%'
and name not like 'Smith%'
and name not like '%Smith';

-- e. list students whose names have exactly 12 characters
select * from student where char_length(name) = 12;

-- f. list students whose names have a maximum length of 12 characters
select * from student where char_length(name) <= 12;

-- g. list students whose names have a maximum length of 12 characters
-- and start with J
select * from student where char_length(name) <= 12 and name like 'J%';

-- h. list students whose names start with J, M or W
select * from student where name like 'J%' or name like 'M%' or name like 'W%';

-- i. list students whose names do not start with J, M or W
select * from student where name not like 'J%'
and name not like 'M%'
and name not like 'W%';

-- j. list students whose first name has exactly 4 characters
select * from student where char_length(substring_index(name, ' ', 1)) = 4;