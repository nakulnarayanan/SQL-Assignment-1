create database employee;
use employee;

create table Departments (department_id int primary key, department_name varchar(100));

create table Location (location_id int primary key, location varchar(30));

create table Employees (employee_id int primary key, employee_name varchar(50), gender enum ('M', 'F') , age int, hire_date date, designation varchar(100),department_id int, 
foreign key(department_id) references departments(department_id), location_id int, foreign key(location_id) references location(location_id), salary decimal(10,2));

alter table Employees add column email varchar(20);

alter table Employees modify column designation varchar(150);

alter table Employees drop column age;

alter table Employees rename column hire_date to date_of_joining;

rename table Departments to Departments_Info;

rename table Location to Locations;

truncate table Employees;

drop table employees;

drop database employee;