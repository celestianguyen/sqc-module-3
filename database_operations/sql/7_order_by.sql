use primary_school_management;

-- a. sort students by name in ascending order
select * from student order by name asc;



-- b. sort students by address in descending order
select * from student order by address desc;

-- c. sort by name ascending and address descending
select * from student order by name asc, address desc;

-- d. sort by name ascending and address ascending
select * from student order by name asc,  address asc;

-- e. sort by name descending and address descending
select * from student order by name desc, address desc;

-- f. sort by name descending, address descending and parent name ascending
select * from student order by name desc, address desc, parent_name asc;