--set function
combine multiple select statment and  getting result in single table

union 
union all
intersect
except

select sid,name from student
union
select did,departmentname from department

select sid from student
union
select did from department

select sid from student
union all
select did from department

select sid from student
intersect
select did from department

select sid from student
except
select did from department

select did from department
except
select sid from student

--this query did not give output


-- top clause

select top(5) * from student

--sorting(order by)
--ascending(asc)
--descending(desc)


select * from student order by name asc


select * from student order by name desc

--distinct(get unique records in particular column)

select distinct (did) from student

--function
--inbuild function
--aggregate function

select avg (feesamount) from fees

select count (feesamount) from fees

select max (feesamount) from fees

select min (feesamount) from fees

select sum (feesamount) from fees

--data and timestamp

SELECT CURRENT_TIMESTAMP
SELECT GETDATE()
SELECT GETUTCDATE()
SELECT SYSDATETIME()
SELECT SYSDATETIMEOFFSET()
SELECT SYSUTCDATETIME()

--dateadd()

select dateadd(year,5,getdate())

--year or yyyy or yy
--quarter or qq or q
--month or mm orm
--dayofyear or dy or y
--day or dd or d
--weekend or  dw or w
--hour or hh
--minute or mi or n
--second or ss or s
--millisecod or ms


--datediff()

select datediff(year,'20031008',getdate())

--datename()
--datepart()

select datename(year,GETDATE())
select datepart(year,GETDATE())

select datename(month,GETDATE())
select datepart(month,GETDATE())

select datename(weekday,GETDATE())
select datepart(weekday,GETDATE())

--day()
--month()
--year()

select day (getdate())
select month (getdate())
select year (getdate())


--isdate()

select isdate('2025023')
select isdate('20250227')

--string function
--ascii

select name,ascii(name) from student

--char()

select char(65)

select name,charindex('b',name) from student

select name,charindex('s',name,5) from student

--left()

select name, left (name,4) from student

select name, right (name,4) from student

select name, substring (name,4,3) from student

--length len

select name,len(name) from student

select name,datalength (name) from student

--example(len)

select len ('   bala   ')

select datalength ('   bala   ')

--lower and upper

select name,lower (name) from student

select name,upper (name) from student

--trim

select trim ('   bala   ')

select ltrim ('   bala   ')

select rtrim ('   bala   ')

--quotename

select name,quotename (name) from student

select name,quotename (name,'{}') from student

--replace

select name,replace (name,'a','b') from student

select name,replicate (name,5) from student

select name,reverse (name) from student

--concat

select name,concat (name,phone_number,email) from student

select name,concat_ws ('--',name,phone_number,email) from student

--group by

select did,count(stdid)from student group by did


--operators

--arithmatic
select stdid,did,(stdid+did) from student
select stdid,did,(stdid-did) from student
select stdid,did,(stdid*did) from student
select stdid,did,(stdid/did) from student
select stdid,did,(stdid%did) from student

--comparison

select * from student where stdid=10
select * from student where stdid!=10
select * from student where stdid<>10
select * from student where stdid<10
select * from student where stdid<=10
select * from student where stdid>10
select * from student where stdid>=10

--logical
--and
select * from student where stdid=1 and name='aarav singh'
select * from student where stdid=1 and name='abishek'
--or
select * from student where stdid=2 or name='Ananya Gupta'
select * from student where stdid=1 and name='abishek'

--like
select * from student where name like '%s%'
select * from student where name like 's%'
select * from student where name like '%s'
--in
select * from student where stdid in (1,4,5,6)
--between
select * from student where stdid between 5 and 15
--not
select * from student where name not like '%s%'
select * from student where stdid not in (1,4,5,6)
select * from student where stdid not between 5 and 15
--all
select * from department
select * from student where did=all(select did from department where deparmentname = 'law')
select * from student where did=all(select did from department where deparmentname = 'law')
--any
select * from student where did=any(select did from department where deparmentname = 'law')
--some
select * from student where did=some(select did from department where deparmentname = 'law')
--exists


create table student_mark(
std_id int primary key,
name varchar(30),
department varchar(30),
mark int
);

INSERT INTO Student_Mark VALUES (1, 'Arun', 'CSE', 420);
INSERT INTO Student_Mark VALUES (2, 'Bala', 'IT', 455);
INSERT INTO Student_Mark VALUES (3, 'Charan', 'ECE', 420);
INSERT INTO Student_Mark VALUES (4, 'Divya', 'EEE', 380);
INSERT INTO Student_Mark VALUES (5, 'Ezhil', 'MECH', 495);
INSERT INTO Student_Mark VALUES (6, 'Farhan', 'CIVIL', 380);
INSERT INTO Student_Mark VALUES (7, 'Gokul', 'CSE', 465);
INSERT INTO Student_Mark VALUES (8, 'Hari', 'IT', 400);
INSERT INTO Student_Mark VALUES (9, 'Indhu', 'ECE', 455);
INSERT INTO Student_Mark VALUES (10, 'Jaya', 'EEE', 430);

INSERT INTO Student_Mark VALUES (11, 'Karthik', 'MECH', 400);
INSERT INTO Student_Mark VALUES (12, 'Lavanya', 'CIVIL', 465);
INSERT INTO Student_Mark VALUES (13, 'Manoj', 'CSE', 375);
INSERT INTO Student_Mark VALUES (14, 'Nandha', 'IT', 495);
INSERT INTO Student_Mark VALUES (15, 'Oviya', 'ECE', 430);
INSERT INTO Student_Mark VALUES (16, 'Prakash', 'EEE', 375);
INSERT INTO Student_Mark VALUES (17, 'Ravi', 'MECH', 420);
INSERT INTO Student_Mark VALUES (18, 'Sneha', 'CIVIL', 480);
INSERT INTO Student_Mark VALUES (19, 'Tamil', 'CSE', 455);
INSERT INTO Student_Mark VALUES (20, 'Uma', 'IT', 380);

INSERT INTO Student_Mark VALUES (21, 'Vijay', 'ECE', 465);
INSERT INTO Student_Mark VALUES (22, 'Yamini', 'EEE', 400);
INSERT INTO Student_Mark VALUES (23, 'Zahir', 'MECH', 430);
INSERT INTO Student_Mark VALUES (24, 'Anu', 'CIVIL', 375);
INSERT INTO Student_Mark VALUES (25, 'Bharath', 'CSE', 495);
INSERT INTO Student_Mark VALUES (26, 'Deepak', 'IT', 420);
INSERT INTO Student_Mark VALUES (27, 'Eswar', 'ECE', 380);
INSERT INTO Student_Mark VALUES (28, 'Fathima', 'EEE', 455);
INSERT INTO Student_Mark VALUES (29, 'Ganesh', 'MECH', 465);
INSERT INTO Student_Mark VALUES (30, 'Hema', 'CIVIL', 400);

select * from student_mark

---ranking function
---row number()
select *,row_number() over(order by mark desc) as result from  student_mark 
select *,row_number() over( partition by department order by mark desc) as result from  student_mark 
---rank()
select *,rank() over(order by mark desc) as result from  student_mark 
---dense_rank()
select *,dense_rank() over(order by mark desc) as result from  student_mark 
---ntile()
select *,ntile(5) over(order by mark desc) as result from  student_mark 
---CTE(common table expression)
with cte_student_mark as(select *,rank() over (order by mark desc) as result from student_mark)
select result,count(std_id) from cte_student_mark group by result

---table variable
declare @sample table(id int, name varchar(50),city varchar(50))
insert into @sample values(1,'bala','sivakasi'),(2,'kumar','chennai'),
(3,'dharsan','sivakasi')
select * from @sample

update @sample set city = 'madurai' where id = 3
select * from @sample

--temp table
--local(#)
create table #sample(id int primary key identity(1,1),name varchar(50))
insert into #sample values ('bala'),('dharsan'),('varsan')
select * from #sample
--global(##)
create table ##sample(id int primary key identity(1,1),name varchar(50))
insert into ##sample values ('bala'),('dharsan'),('varsan')
select * from ##sample
--error (exception handling)
begin try
select 1/0
end try
begin catch
select error_number() as num,error_severity(),error_state(),error_line(),error_message(),error_procedure()
end catch
