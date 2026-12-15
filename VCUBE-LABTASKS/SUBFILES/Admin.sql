create user 'vamsi'@'localhost' identified by '12345';
create user 'vamsi'@'%' identified by '12345';

grant select,update,create,drop on vcube. * to 'vamsi'@'localhost';

-- use vcube;

create table if not exists student (
studentid int,
studentName varchar(40),
courseid int,
primary key(studentid),
foreign key(courseid) references course(courseid)
);

insert into student values (1,'vardhan',1),(2,'shankar',3),(3,'siva',2);
insert into student(studentid,studentName,courseid) values (4,'fizal',5);

select * from student;

alter table student 
add column branchid int,
add constraint fk1 foreign key(branchid) references branch(branchid);

INSERT INTO student (branchid)
VALUES(100) ;

SHOW CREATE TABLE student;
desc student;

UPDATE student
SET branchid = 100
WHERE studentid = 1;

UPDATE student
SET branchid = 101
WHERE studentid = 2;

UPDATE student
SET branchid = 102
WHERE studentid = 3;

UPDATE student
SET branchid = 100
WHERE studentid = 4;
