
use family

create database family

create table family (
snumber int primary key identity(1,1),
sonname char(100),
father_name char(100),
phoneno bigint unique,
city varchar(50),
dob date
);


drop table family

select * from family

insert into family values ('asraf ali','shahabudeen',9994433442)
insert into family values ('mumtajbegum','shahabudeen',9965115475)
insert into family values ('jaffar ali','shahabudeen',8870000811)
insert into family values ('akbar ali','shahabudeen',9597510553)
insert into family values ('samsath','shahabudeen',8220586500)
insert into family values ('appasali','shahabudeen',8144558888)

select * from family

alter table family alter column sonname varchar(50);

alter table family add mothername varchar(50);

alter table family add age int;

alter table family drop column age

alter table family add  city varchar(50)

alter table family add age int

update family set mothername = 'rasool beevi'

update family set age = 55, city = 'madurai' where snumber = 1

update family set age = 50,city = 'thanjauvr' where snumber = 2

update family set age = 48 where snumber = 3

update family set city = 'tnj' where snumber = 3

update family set city = 'tnj' where snumber in  (4,5,6)

update family set age = 40  where snumber in  (6)

update family set city = 'trichy' where snumber =  (6)

alter table family add salary int

update family set salary =30000 where snumber= (6)

alter table family add dob date

update family set dob =15071991 where snumber= 6

alter table family add father_name varchar(100)

truncate table family

insert into family (sonname,father_name,phoneno,city,dob) values ('asraf ali','shahabudeen',1234566778,'thanjauvr','1970-11-10')
insert into family (sonname,father_name,phoneno,city,dob) values ('mumtajbegum','shahabudeen',1234567890,'madurai','1975-10-19')
insert into family (sonname,father_name,phoneno,city,dob) values ('jaffar ali','shahabudeen',0987654321,'chennai','1982-09-06')
insert into family(sonname,father_name,phoneno,city,dob) values ('akbar ali','shahabudeen',2233445566,'coimbatore','1986-07-08')
insert into family(sonname,father_name,phoneno,city,dob) values ('samsath','shahabudeen',3344556677,'pudhukottai','1990-12-03')
insert into family(sonname,father_name,phoneno,city,dob) values ('appasali','shahabudeen',4455667788,'trichy','1992-04-07')

select row_number() over (order by snumber) as sno,
 * from family;

SELECT column_name(s)
FROM table1
INNER JOIN table2
ON table1.column_name = table2.column_name;

SELECT column_name(s)
FROM table_name
WHERE condition
GROUP BY column_name(s)
ORDER BY column_name(s);

SELECT COUNT(CustomerID), Country
FROM Customers
GROUP BY Country;

SELECT COUNT(CustomerID), Country
FROM Customers
GROUP BY Country
ORDER BY COUNT(CustomerID) DESC;