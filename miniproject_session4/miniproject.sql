create database online_learning;
use  online_learning;

create table student (
    student_id varchar(20) primary key,
    full_name varchar(100) not null,
    date_of_birth date,
    email varchar(100) not null unique
);

create table instructor (
    instructor_id varchar(20) primary key,
    full_name varchar(100) not null,
    email varchar(100) not null unique
);

create table course (
    course_id varchar(20) primary key,
    course_name varchar(100) not null,
    description text,
    number_of_lessons int check (number_of_lessons > 0),
    instructor_id varchar(20),
    foreign key (instructor_id) references instructor(instructor_id)
);

create table enrollment (
    enrollment_id int auto_increment primary key,
    student_id varchar(20),
    course_id varchar(20),
    enrollment_date date not null,
    foreign key (student_id) references student(student_id),
    foreign key (course_id) references course(course_id),
    unique (student_id, course_id)
);

create table result (
    student_id varchar(20),
    course_id varchar(20),
    midterm_score decimal(4,2) check (midterm_score between 0 and 10),
    final_score decimal(4,2) check (final_score between 0 and 10),
    primary key (student_id, course_id),
    foreign key (student_id) references student(student_id),
    foreign key (course_id) references course(course_id)
);

insert into instructor (instructor_id, full_name, email) 
values
('ins01', 'Dr. Smith', 'smith@gmail.com'),
('ins02', 'Dr. John', 'john@gmail.com'),
('ins03', 'Dr. Anna', 'anna@gmail.com'),
('ins04', 'Dr. David', 'david@gmail.com'),
('ins05', 'Dr. Lisa', 'lisa@gmail.com');

insert into course (course_id, course_name, description, number_of_lessons, instructor_id) 
values
('cs101', 'SQL Basics', 'Learn SQL from scratch', 20, 'ins01'),
('cs102', 'Web Development', 'HTML CSS JS', 25, 'ins02'),
('cs103', 'Data Science', 'Python for data analysis', 30, 'ins03'),
('cs104', 'Java Programming', 'Core Java', 22, 'ins04'),
('cs105', 'AI Intro', 'Basic AI concepts', 18, 'ins05');

insert into student (student_id, full_name, date_of_birth, email) 
values
('stu01', 'Nguyen Van A', '2002-05-10', 'a@gmail.com'),
('stu02', 'Tran Thi B', '2001-03-15', 'b@gmail.com'),
('stu03', 'Le Van C', '2003-02-15', 'hungnm@student.edu'),
('stu04', 'Pham Thi D', '2004-08-05', 'tungo@student.edu'),
('stu05', 'Hoang Van E', '2004-12-30', 'vietdung@student.edu');

insert into enrollment (student_id, course_id, enrollment_date) 
values
('stu01', 'cs103', '2026-04-01'),
('stu02', 'cs101', '2026-04-01'),
('stu03', 'cs105', '2026-04-02'),
('stu04', 'cs103', '2026-04-03'),
('stu05', 'cs102', '2026-04-05');

insert into result (student_id, course_id, midterm_score, final_score) 
values
('stu01', 'cs103', 8.5, 9.0),
('stu02', 'cs101', 7.0, 8.0),
('stu03', 'cs105', 9.0, 9.5),
('stu04', 'cs103', 6.5, 7.5),
('stu05', 'cs102', 8.0, 8.5);

update student
set email = 'aa@gmail.com'
where student_id = 'stu01';

update course
set description = 'Python for data analysis'
where course_id = 'cs103';

update result
set final_score = 10.0
where student_id = 'stu01' and course_id = 'cs103';

delete from result
where student_id = 'stu04' and course_id = 'cs103';
delete from enrollment
where student_id = 'stu04' and course_id = 'cs103';

select * from student;
select * from instructor;
select * from course;

select s.full_name, s.date_of_birth, c.course_name, e.enrollment_date
from enrollment e, student s, course c
where e.student_id = s.student_id
and e.course_id = c.course_id;

select s.full_name, c.course_name, r.midterm_score, r.final_score
from result r, student s, course c
where r.student_id = s.student_id
and r.course_id = c.course_id;