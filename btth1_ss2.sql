create database btth1_ss2;
use btth1_ss2;

create table persons(
	person_id int primary key,
    last_name varchar(20) not null,
    first_name varchar(20) not null,
    email varchar(30) unique,
    address varchar(20),
    city varchar(20)
);

create table hobbies(
	id int primary key,
    name_hobby varchar(100) check(length(name_hobby) > 4),
    person_id int,
    foreign key (person_id) references persons (person_id)
);