create database employee;
use employee;

create table Department (department_id int primary key, department_name varchar(100) unique not null);

create table Location (location_id int auto_increment primary key, location varchar(30) not null unique );

create table Employees (employee_id int primary key, employee_name varchar(50) not null, gender enum ('M', 'F') , age int check (age >= 18), hire_date date default (current_date), 
designation varchar(100),department_id int, foreign key(department_id) references department(department_id), location_id int, 
foreign key(location_id) references location(location_id), salary decimal(10,2));

