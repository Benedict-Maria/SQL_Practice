use mydb;
drop table if exists empl;
drop table if exists contacts;

# PRIMARY KEY, NOT NULL, DEFAULT, CHECK, UNIQUE, FOREIGN KEY
CREATE TABLE empl 
	(empid numeric(5) primary key, 
	ename varchar(20) not null, 
	deptid smallint, 
	desig varchar(30) default 'TBA', 
	doj date default(current_date()),  
	salary decimal(8,2) check(salary>=5000),
    pan char(10) unique); 
DESCRIBE empl;
INSERT into empl values(101,'Rajaram',10,'Sales Executive','2019-01-10',12000,'abcde2122a');
INSERT into empl (empid,ename,deptid,salary,PAN) values (105,'Shabeer',20,10000,'abcde2122b');

select * from empl;
-- DATA INTEGRITY
      -- -> data types --> what type of data with data range(column width)  eg: mobile numeric(10)
      -- -> constraints eg: length(mobile) = 10
      -- -> programmed vaidations 
      
-- numeric / decimal --> number of digits
-- tiny int = 0 to 255,
-- small int = 0 to 60000,
-- medium int = upto 10000000,int,big int --> knowing abosolute value
-- char --> text / string --> fixed length storage eg: name char(10) --> 'Mani      ' --> retriving very easy -->process efficient
-- varchar --> text --> varying length storage --> only english language --> ASCII eg: name varchar(10) -->max 10, otherwise how much we want --> storage efficient 
-- varchar2 --> support multi-language storage (tamil,malayalam,...) --> UNIcode date
-- date  
-- time --> purely time basis, in hour
-- datetime / timestamp --> only 24hrs
-- text
-- json

# REFERENTIAL INTEGRITY
drop table if exists contacts;
create table contacts
	(empid numeric(5), 
    foreign key (empid) references EMPL(empid),
	contact varchar(30), 
    type varchar(20));
Insert into contacts values (101,'raja@gmail.com','email personal');
insert into contacts values (105,'4432567899','landline home');

select * from empl left join contacts on empl.empid=contacts.empid;

update contacts set empid=110 where empid=101; -- generate error
update empl set empid=110 where empid=101; -- this too generate error

select * from empl left join contacts on empl.empid=contacts.empid;
delete from empl where empid=102; -- at first, generate error

delete from contacts where empid=102;
delete from empl where empid=102;

select * from empl  join contacts on empl.empid=contacts.empid;

drop table if exists contacts;

create table contacts
	(empid numeric(5), 
    foreign key (empid) references empl(empid) on delete cascade, -- automatically delete when that foreign key is primary key in other tables
	contact varchar(30), type varchar(20));
Insert into contacts
	values (101,'raja@gmail.com','email personal');

select * from empl  join contacts on empl.empid=contacts.empid;

DELETE FROM EMPL WHERE EMPID=101;

select * from empl  join contacts on empl.empid=contacts.empid;

# in mysql not null, unique and default can be dropped by modifying the columns
alter table EMPL modify column ename varchar(20) null;

alter table EMPL modify empid numeric(5) primary key;
alter table contacts add constraint foreign key (empid) references EMPL(empid);

describe EMPL;
describe contacts;

select * from EMPL left join contacts on EMPL.empid=contacts.empid;

# Naming Constraints
CREATE TABLE Persons (
    ID int,
    LastName varchar(255) NOT NULL,
    FirstName varchar(255),
    Age int,
    constraint cage check(age<100),
    primary key(id)
);
describe persons;
drop table persons;

create table customer(cust_id numeric(5),
                      cname varchar(20));
show tables;
select * from customer; # table --> definitions
describe customer;
insert into customer values (100,'Mani'), -- positional
							(101,'Maria'),
                            (102,'Cyril'),
							(103,'Christa'),
                            (104,'Louis'),
                            (105,'Panimalar');
insert into customer values(106,'Manisha','2025-01-26',300.00,101);
drop table if exists customer;
select * from customer;
update customer set orderdate = '2025-02-28';
update customer set orderid = 105 where cust_id = 102;
-- data change --> update , definition change --> alter
alter table customer add column orderdate date;
alter table customer add column (orderamt numeric(8,2) -- ______.__  
                     ,orderid numeric(5));
update customer set orderamt = 500; -- column level updates
update customer set orderamt = 300.00 where cust_id = 102; -- row level updates
alter table customer modify column cname varchar(10);
alter table customer modify column cname varchar(2); -- generate error

alter table customer drop column orderdate;
truncate table customer;  -- data alone gone
drop table customer;  -- data + definition is gone

create table empdup as select * from emp;
select * from empdup;
delete from empdup where dept = 'sales';
delete from empdup;  -- same as truncate




-- DDL - Data Definition Language --> create, alter, drop, truncate
-- DML - Data Manipulation Language --> insert, delete, update
-- DQL - Data Query Language --> select 