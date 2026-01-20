use test_db;
drop table enrollment;
drop table subject;
drop table teacher;
create table if not exists Teacher(
magiangvien varchar(100) primary key,
hoten varchar(100) not null,
email char(100) not null
);
create table if not exists subject(
subject_id varchar(100) primary key,
subject_name char(100),
credit int check(credit>0)
);
alter table subject add teacher_id varchar(100);
alter table subject add foreign key(teacher_id)references teacher(magiangvien);