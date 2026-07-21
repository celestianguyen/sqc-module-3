--  create database
create database primary_school_management;

-- use db
use primary_school_management;

-- create teacher table
create table teacher (
    id char(5) primary key,
    name varchar(255)
);

-- create class table
create table class (
    id char(5) primary key,
    name varchar(255),
    homeroom_teacher_id char(5),
    school_year varchar(50),
    foreign key (homeroom_teacher_id) references teacher(id)
);

-- create table student
create table student (
    id char(5) primary key,
    name varchar(255),
    parent_name varchar(255),
    gender varchar(10),
    address varchar(255),
    class_id char(5),
    foreign key (class_id) references class(id)
);

-- create table subject
create table subject (
    id char(5) primary key,
    name varchar(255)
);

-- create table study_result
create table study_result (
    student_id char(5),
    semester varchar(10),
    subject_id char(5),
    midterm_score float,
    final_score float,
    final_exam_datetime datetime,
    primary key (student_id, semester, subject_id),
    foreign key (student_id) references student(id),
    foreign key (subject_id) references subject(id)
);

-- create table subject_assignment ok
create table subject_assignment (
    teacher_id char(5),
    class_id char(5),
    subject_id char(5),
    semester varchar(10),
    primary key (teacher_id, class_id, subject_id, semester),
    foreign key (teacher_id) references teacher(id),
    foreign key (class_id) references class(id),
    foreign key (subject_id) references subject(id)
);