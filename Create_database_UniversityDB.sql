-- Create database UniversityDB
create database UniversityDB;
-- Create schema university
create schema university;
-- Create table Students
create table university.students(
	student_id bigserial primary key,
	first_name varchar(50) not null,
	last_name varchar(50) not null,
	birth_date date,
	email varchar(200) not null unique
);
-- Create table Courses
create table university.courses(
	course_id bigserial primary key,
	course_name varchar(100) not null,
	credits int
);
-- Create table Enrollments
create table university.enrollments(
	enrollment_id bigserial primary key,
	student_id bigint not null references university.students(student_id),
	course_id bigint not null references university.courses(course_id),
	enroll_date date
);
-- View database list
select datname from pg_database;
-- View schema list
select schema_name
from information_schema.schemata;
-- View table structure
select
	column_name,
	data_type,
	is_nullable,
	column_default
from
	information_schema.columns
where
	table_name in ('students', 'courses', 'enrollments');
