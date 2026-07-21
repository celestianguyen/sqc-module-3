use primary_school_management;

-- insert in4 into teacher
insert into teacher (id, name)
values ('T0001','John Smith'),
       ('T0002','Michael Brown'),
       ('T0003','Emma Wilson'),
       ('T0004','David Miller'),
       ('T0005','Daniel Taylor'),
       ('T0006','Sophia Anderson'),
       ('T0007', 'James Thomas'),
       ('T0008','William Jackson'),
       ('T0009','Olivia Harris'),
       ('T0010','Benjamin Clark');
       
-- insert data into class
insert into class (id, name, homeroom_teacher_id, school_year)
values ('C0001','Class 1A','T0001','2022-2023'),
       ('C0002','Class 2A','T0003','2022-2023'),
       ('C0003','Class 1B','T0002','2022-2023'),
       ('C0004','Class 2B','T0005','2022-2023'),
       ('C0005','Class 3A', 'T0004','2022-2023'),
       ('C0006','Class 4A', 'T0006','2022-2023'),
       ('C0007','Class 3B', 'T0008','2022-2023'),
       ('C0008','Class 4B', 'T0010','2022-2023'),
       ('C0009','Class 5A', 'T0007','2022-2023'),
       ('C0010','Class 5B', 'T0009','2022-2023');
       
-- insert data to student
insert into student (id, name, parent_name, gender, address, class_id)
values ('S0001', 'John Carter', 'Michael Carter', 'Male', 'New York', 'C0001'),
       ('S0002', 'Emma Brown', 'David Brown', 'Female', 'Chicago', 'C0002'),
       ('S0003', 'William Scott', 'James Scott', 'Male', 'Houston', 'C0001'),
       ('S0004', 'Sophia Davis', 'Daniel Davis', 'Female', 'Seattle', 'C0003'),
       ('S0005', 'Benjamin Wilson', 'Robert Wilson', 'Male', 'Boston', 'C0004'),
       ('S0006', 'Olivia Moore', 'Thomas Moore', 'Female', 'Miami', 'C0005'),
       ('S0007', 'James Walker', 'Andrew Walker', 'Male', 'Dallas', 'C0006'),
       ('S0008', 'Charlotte Hall', 'Christopher Hall', 'Female', 'Denver', 'C0007'),
       ('S0009', 'Henry Allen', 'Matthew Allen', 'Male', 'Phoenix', 'C0008'),
       ('S0010', 'Amelia Young', 'Joseph Young', 'Female', 'San Diego', 'C0009');
       
-- insert data into subject
insert into subject (id, name)
values ('SB001', 'Mathematics'),
       ('SB002', 'Literature'),
       ('SB003', 'History'),
       ('SB004', 'Geography'),
       ('SB005', 'Biology'),
       ('SB006', 'Physics'),
       ('SB007', 'Chemistry'),
       ('SB008', 'Civic Education'),
       ('SB009', 'Physical Education'),
       ('SB010', 'Music');
       
-- data inserted into study_result
insert into study_result
(student_id, semester, subject_id, midterm_score, final_score, final_exam_datetime)
values ('S0001', 'Semester 1', 'SB001', 8.5, 9.0, '2023-01-15 08:00:00'),
       ('S0002', 'Semester 1', 'SB001', 7.0, 7.5, '2023-01-15 09:30:00'),
       ('S0003', 'Semester 1', 'SB001', 6.5, 7.0, '2023-01-15 08:00:00'),
       ('S0004', 'Semester 1', 'SB001', 8.0, 8.5, '2023-01-15 09:30:00'),
       ('S0005', 'Semester 1', 'SB001', 9.0, 9.5, '2023-01-15 08:00:00'),
       ('S0006', 'Semester 1', 'SB001', 7.5, 8.0, '2023-01-15 09:30:00'),
       ('S0007', 'Semester 1', 'SB001', 6.0, 6.5, '2023-01-15 08:00:00'),
       ('S0008', 'Semester 1', 'SB001', 8.5, 9.0, '2023-01-15 09:30:00'),
       ('S0009', 'Semester 1', 'SB001', 7.0, 7.5, '2023-01-15 08:00:00'),
       ('S0010', 'Semester 1', 'SB001', 6.5, 7.0, '2023-01-15 09:30:00');
       
-- subject_assignment
insert into subject_assignment (teacher_id, class_id, subject_id, semester)
values ('T0001', 'C0001', 'SB001', 'Semester 1'),
       ('T0002', 'C0003', 'SB002', 'Semester 1'),
       ('T0003', 'C0002', 'SB003', 'Semester 1'),
       ('T0004', 'C0004', 'SB004', 'Semester 1'),
       ('T0005', 'C0005', 'SB005', 'Semester 1'),
       ('T0006', 'C0006', 'SB006', 'Semester 1'),
       ('T0007', 'C0007', 'SB007', 'Semester 1'),
       ('T0008', 'C0008', 'SB008', 'Semester 1'),
       ('T0009', 'C0009', 'SB009', 'Semester 1'),
       ('T0010', 'C0010', 'SB010', 'Semester 1'),
       ('T0001', 'C0001', 'SB001', 'Semester 2'),
       ('T0002', 'C0003', 'SB002', 'Semester 2'),
       ('T0003', 'C0002', 'SB003', 'Semester 2'),
       ('T0004', 'C0004', 'SB004', 'Semester 2'),
       ('T0005', 'C0005', 'SB005', 'Semester 2'),
       ('T0006', 'C0006', 'SB006', 'Semester 2'),
       ('T0007', 'C0007', 'SB007', 'Semester 2'),
       ('T0008', 'C0008', 'SB008', 'Semester 2'),
       ('T0009', 'C0009', 'SB009', 'Semester 2'),
       ('T0010', 'C0010', 'SB010', 'Semester 2');

       
       