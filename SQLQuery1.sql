create database fristtable


CREATE TABLE firsttable (f_id int, Name Varchar (50), City Varchar (50) )

Select * from firsttable


Drop Table fristtable


Insert into firsttable  values (1, 'sharan', 'chennai'), (2, 'jeevi' , 'chennai'), (3, 'sam', 'velachery')

Insert into firsttable  (f_id, Name) values (4, 'achu')
Insert into firsttable  (f_id, Name) values (5, 'ranjith')


CREATE TABLE secondtable (f_id int Primary Key,Name Varchar(50) ,City Varchar (50))

Insert into secondtable  values (1, 'pavesh' , 'chennai')
Insert into secondtable values ( 2, 'vicky', 'velachery')

Select * from secondtable

CREATE TABLE thirdtable (f_id int Primary key identity (1,1),Name Varchar (50) ,City Varchar(50))

Insert into thirdtable values (  'vicky', 'pudhukottai'),( 'sam','chennai')

select * from thirdtable

create table laboursdetails (empid int primary key identity(1,1),name varchar(50),E_age int,city varchar(50),phonenumber bigint)

insert into laboursdetails values ('sanjay',23,'tnj',8870515739)
insert into laboursdetails values('saran',20,'villupuram',8870515730)
insert into laboursdetails values('sai',28,'trichy',8870515734)
insert into laboursdetails values('vijay',27,'coimbatore',8870515735)
insert into laboursdetails values('sam',26,'ramnad',8870515736)
insert into laboursdetails values('ram',24,'pudhukottai',8870515732)
insert into laboursdetails values('bala',18,'vellore',8870515788)
insert into laboursdetails values('abiram',28,'erode',8870515755)
insert into laboursdetails values('gokul',25,'chennai',8870515711)
insert into laboursdetails values('heamanth',29,'madurai',8870515725)


select * from laboursdetails

alter table laboursdetails  alter column name char(50)

alter table laboursdetails  add email varchar(50)

alter table laboursdetails   drop column email

exec sp_rename 'employelist1','laboursdetails'

exec sp_rename 'laboursdetails.name','lname'

select * from laboursdetails

update laboursdetails set lname= 'sanjay' 
update laboursdetails set lname='saran' where empid=4
update laboursdetails set lname= 'ram' where empid in (1,2,3)
update laboursdetails set lname='sam' where empid between 5 and 9
update laboursdetails set age=34, city='thanjauvr' where empid= 3

truncate table laboursdetails


insert into laboursdetails values ('sanjay',23,'tnj',8870515739)
insert into laboursdetails values('saran',20,'villupuram',8870515730)
insert into laboursdetails values('sai',28,'trichy',8870515734)
insert into laboursdetails values('vijay',27,'coimbatore',8870515735)
insert into laboursdetails values('sam',26,'ramnad',8870515736)
insert into laboursdetails values('ram',24,'pudhukottai',8870515732)
insert into laboursdetails values('bala',18,'vellore',8870515788)
insert into laboursdetails values('abiram',28,'erode',8870515755)
insert into laboursdetails values('gokul',25,'chennai',8870515711)
insert into laboursdetails values('heamanth',29,'madurai',8870515725)


delete from laboursdetails
select*from laboursdetails
delete from laboursdetails where empid =9
delete from laboursdetails where empid in (10,11,12)
delete from laboursdetails where empid between 13 and 15

select* from laboursdetails where empid =3

select*from laboursdetails where empid in (4,5,7)

select * from laboursdetails where empid between 2 and 8 select lname, E_age from laboursdetails
begin tran rollback 
begin tran
update laboursdetails set lname='ram' where empid=2
commit
select * from laboursdetails

begin tran insert into laboursdetails values ('heamanth',29,'madurai',8870515725) save tran s1
begin tran insert into laboursdetails values ('sanjay',23,'tnj',8870515739) save tran s2
begin tran insert into laboursdetails values ('sai',28,'trichy',8870515734) save tran s3 
begin tran insert into laboursdetails values ('abiram',28,'erode',8870515755) save tran s4
begin tran insert into laboursdetails values ('vijay',27,'coimbatore',8870515735) save tran s5
begin tran insert into laboursdetails values('gokul',25,'chennai',8870515711) save tran s6
begin tran insert into laboursdetails values('ram',24,'pudhukottai',8870515732) save tran s7
begin tran insert into laboursdetails values ('bala',18,'vellore',8870515788) save tran s8

begin tran rollback tran s4

create table cons ( cid int primary key identity(1,1),
cname varchar (50) not null,cmobile bigint unique,
cmail varchar(50) constraint uq_cmail unique,
city varchar (50) constraint df_city default 'chennai',
cage int constraint ck_age check (cage>18))

insert into cons values ('bala',8056631520,'bala1@gmail.com','sivakasi',22)

select * from cons

insert into cons (cmobile,cmail,city,cage) values (6677887799,'balaa@gmail.com',22)

insert into cons (cname,cmobile,cmail,cage) values ('udhay',9999884455,'udhay@mail.com',33)

insert into cons values ('dharshan', 8899070803,'dharshan@gmail.com','sivakasi',7)

CREATE TABLE Student (
stdid INT IDENTITY(1,1) PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 phone_number BIGINT,
 email VARCHAR(100)
);

INSERT INTO Student (name, phone_number, email) VALUES ('Aarav Singh', 9876543210, 'aarav@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Ananya Gupta', 9123456780, 'ananya@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Rahul Sharma', 9988776655, 'rahul@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Priya Patel', 9098765432, 'priya@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Rohan Das', 9012345678, 'rohan@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Sneha Reddy', 9876501234, 'sneha@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Karthik Rao', 9812340099, 'karthik@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Isha Jain', 9645231001, 'isha@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Varun Kumar', 9456123009, 'varun@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Neha Singh', 9345012300, 'neha@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Aditya Verma', 9876102345, 'aditya@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Ritu Sharma', 9321567890, 'ritu@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Vivek Kumar', 9765123400, 'vivek@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Smriti Rao', 9988801234, 'smriti@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Harsh Patel', 9543216789, 'harsh@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Sana Ali', 9087654321, 'sana@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Rishi Sharma', 9090909090, 'rishi@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Anjali Shah', 9876123456, 'anjali@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Mohit Gupta', 9911223344, 'mohit@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Divya Singh', 9001122334, 'divya@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Arjun Kapoor', 9786543120, 'arjun@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Meera Nair', 9654321789, 'meera@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Rajat Jain', 9877001122, 'rajat@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Shruti Mehta', 9212345670, 'shruti@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Ravi Kumar', 9876509876, 'ravi@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Tanya Sehgal', 9011223344, 'tanya@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Vikas Yadav', 9898989898, 'vikas@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Pooja Joshi', 9123098765, 'pooja@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Siddharth Roy', 9801234567, 'siddharth@mail.com');
INSERT INTO Student (name, phone_number, email) VALUES ('Nisha Kumari', 9700001234, 'nisha@mail.com');



select * from student

create table department (departmentid int primary key identity(100001,1), deparmentname varchar (80))
insert into department values ( 'political science')
insert into department values ( 'engineering')
insert into department values('computer science')
insert into department values ('nursing')
insert into department values('accounting finance')
insert into department values('information technology')
insert into department values ('mechanical')
insert into department values( 'law')
insert into department values(' economics') 
insert into department values (' commerce')
insert into department values ('psychology')

select*from department

create table fees (feesid int primary key identity(100001,1), feesamount int not null)

insert into fees values(44000)

insert into fees values (48000)

insert into fees values (52000)

insert into fees values (64000)

insert into fees values (68000)

insert into fees values (72000)

insert into fees values (76000)

insert into fees values (82000)

insert into fees values (86000)

insert into fees values (90000)

select * from fees

alter table cons drop constraint [UQ__cons__1548407890A32050],[uq_cmail],[ck_age],[df_city]

alter table cons add  constraint uq_cmail unique(cmail)

alter table cons add constraint df_city default 'chennai'for city

alter table cons add constraint ck_age check(cage>18)

alter table cons alter column cname varchar(50) not null

ALTER TABLE student ADD CONSTRAINT fk_dept FOREIGN KEY (stdid) REFERENCES department(deptid);

exec sp_rename 'department.departmentid','did'
exec sp_rename 'fees.feesid','fid'

alter table student add did int constraint fk_dept foreign key references department (did) 

update student set did = 100001 where stdid  in (1,3,8,9)
update student set did = 100002 where stdid  in (2,4,5,6)
update student set did = 100003 where stdid  in (7,10,12,14)
update student set did = 100004 where stdid  in (20,17,15,19)
update student set did = 100005 where stdid  in (13,11,16,18)

select * from student

select * from student inner join  department on department.did=student.did

select  student.name,department.did from student inner join department on department.did = student.did 

select







alter table department add fid int constraint fk_fees foreign key references fees(fid)

select * from fees

update department set fid =100001 where did = 100002

update department set fid =100002 where did = 100004

update department set fid =100003 where did = 100006

update department set fid =100004 where did = 100008

update department set fid =100005 where did = 100010




