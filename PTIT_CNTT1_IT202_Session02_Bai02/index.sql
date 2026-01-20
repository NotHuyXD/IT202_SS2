use test_db;
drop table Student;
drop table Subject;
create table Student(
masinhvien varchar(100) primary key,
hoten varchar(100) not null
);
create table Subject(
mamonhoc varchar(100) primary key,
tenmonhoc char(100),
sotinhchi int check(sotinhchi>0)
);
insert into Subject values ('n24dtcn009','toán học',10);
-- insert into Subject values ('n24dtcn055','văn',0);
select * from Subject