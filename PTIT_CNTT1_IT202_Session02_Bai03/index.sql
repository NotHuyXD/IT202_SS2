use test_db;
drop table Enrollment;
drop table student;
drop table subject;
create table student(
student_id varchar(100) primary key,
full_name varchar(100) not null
);
create table subject(
subject_id varchar(100) primary key,
subject_name char(100),
credit int check(credit>0)
);
create table Enrollment(
student_id varchar(100),
subject_id varchar(100),
register_date date,
primary key(student_id,subject_id),
foreign key (student_id) references student(student_id),
foreign key (subject_id) references subject(subject_id)
);
insert into subject values ('n24dtcn009','toan hoc',10);
insert into student values ('n24dtcn008','cuong');
insert into Enrollment values('n24dtcn008','n24dtcn009','2026-01-12');

select * from subject;
select * from Enrollment;
