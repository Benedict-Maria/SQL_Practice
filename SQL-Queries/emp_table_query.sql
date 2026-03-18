create database mydb;
use mydb;  

CREATE TABLE EMP
	(EMPID NUMERIC(3),
    ENAME VARCHAR(50),
    DEPT VARCHAR(20),
    DESIG VARCHAR(30),
    GENDER CHAR(6),
    DOJOIN DATE,
    DOBIRTH DATE,
    SALARY NUMERIC(10,2),
    LOCATION VARCHAR(30),
    TYPE CHAR(1),   -- Contract , Temporary , Intern , Regular --  
    MOBILE NUMERIC(10));
    
show tables;

INSERT INTO EMP VALUES 
(101,'Rajaram Sundaram','sales','Sales Executive','M','2019-01-10','1980-01-16',12000,'chennai','C',9988776655);
INSERT INTO EMP VALUES
(102,'Abinaya Krishnamoorthy','sales','Sales Executive','F','2021-02-15','1999-03-22',10000,'chennai','T',8978675645),
(103,'Naveen Chidambaram','accounts','Manager Manager','M','2023-01-19','1985-04-18',15000,null,'R',8698756432),
(104,'Shabeer Salman Khan','accounts','Junior Executive','M','2023-02-26','1990-06-14',10000,'delhi','C',9089876776),
(105,'Sureshkumar Venkatesan','sales','Sales Manager','M','2016-04-29','1999-07-31',38000,'chennai','R',9887342312),
(106,'Gayathri Srinivasan','IT','Developer Developer','F','2018-06-30','1980-12-11',60000,'delhi','R',8923546123),
(107,'Anu Rajagopal','IT','Testing Testing','F','2015-08-23','2003-09-10',12000,'bangalore','I',7865321986),
(108,'Ashokumar Maheswaran','IT','Testing Testing','M','2023-12-17','2001-06-15',12000,null,'I',8900334455),
(109,'Charles Joseph','sales','Sales Manager','M','2024-07-16','2000-05-05',38000,'delhi','R',8971134231),
(110,'Ashok Narayanan','IT','Developer Developer','M','2024-03-13','1999-08-23',45000,'bangalore','R',9003276765),
(111,'Annie David','accounts','Manager Manager','F','2024-02-21','1985-07-07',15000,'delhi','R',9677254321),
(112,'Kavya Rajkumar','sales','Sales Executive','F','2023-05-14','1989-11-27',12000,'bangalore','I',8220797988);

select * from emp;  -- copy of original table(which in server)-- 

select * from emp limit 3;   -- Limit ---> Modifier / Class --  
select * from emp limit 3 offset 3;   

select * from emp order by salary;
select * from emp order by dobirth desc;
select empid , ename from emp order by ename;
select empid , ename, dept 
	   from emp order by dept;  -- categorical columns / dimensions (set of values repeats) 
select * from emp order by dojoin;

select ename as Employee_Name , dojoin as Date_Of_Join , salary 
       from emp order by salary;   #column alias

select empid as Employee_ID , ename as Employee_Name ,salary, location , desig
        from emp order by desig,salary;  #hierarchial Ordering
        
#static expression --> number is fixed(given by us)        
select empid , ename, 2+5 as summ from emp;#numeric expression--->numeric operator  
# expressions are row context

#dynamic expression
select empid , ename , salary , salary/30 as per_day_salary from emp; 
select empid , ename , salary , salary * 12 as per_annum_salary from emp;  
select empid , ename , salary , salary+(salary/30) from emp;
#calculated columns / --> the output of those query

#relational expression --> comparision -->decision making -->true or false
select empid, ename , 10>3 , 20<8 from emp;

#selections / filtering --> process name query
select empid , ename , dept , salary from emp where salary = 10000;
select * from emp where salary > 10000;
select empid , ename , desig , salary from emp where salary < 15000;

#logical operations
select empid , ename , desig , salary 
       from emp where salary > 10000 and salary < 15000;
select empid , ename , desig , salary 
       from emp where salary = 10000 or salary = 12000;
select empid , ename , dept from emp where dept ='sales'; 

#SQL only checks as table_name, column_name and any keyword in SQL , so use ''
select empid , ename , dept , salary 
       from emp where (dept = 'sales' or dept='IT') and salary > 10000;
       
select * from emp where dojoin = '2019-01-10';
select empid, ename , dojoin
	   from emp where dojoin >= '2023-01-01' and dojoin <= '2025-12-31';
       
# if quotation is not used , treat that as expression , so use ''
#ISO - > International Standard (year - month - date)

#range of values
select empid, ename, salary from emp where salary between 10000 and 50000;
select empid, ename , dept, salary from emp where dept in ('sales','IT');

# null --> type of data --> unknown --> inert 
#select * from emp where location = null;   
            #unknown values are not compared (eg: 10>unknown --> undefined)
            
select * from emp where location is null;
select * from emp where location is not null;

#REGULAR EXPRESSION
select * from emp where ename regexp '^a';
select * from emp where ename regexp '^a' or ename regexp 'n$'; # otherwise
select * from emp where ename regexp '^a|n$'; # | --> vertical bar --> like or operator
select * from emp where ename regexp '^[as]'; # set of values --> [] --> only specific pattern(starting, ending,..)
select * from emp where dojoin regexp '^2023';
select * from emp where dojoin regexp '^2023|^2024';

#FUNCTIONS
# TRANSFORMATIONS --> changing the data according to our desire / requirement
select ename, upper(ename), lower(ename), length(ename) from emp; #ename -> argument to that function
#return value from the function --> the output we obtained from our function

#function signature --> replacing the values
select ename , dojoin , replace(dojoin,'-','/') as date_of_join from emp;

#using substring
#(substring(column_name , from_where_start(index) , from_that_upto_where)
select ename , substring(ename,1,3) from emp; 
select ename , substring(ename,3,7) from emp;
select ename , substring(ename,5) from emp; # last is optional
select ename , substring(ename,-6) from emp; # from last position

#COLIUMN SPLIT
select empid , ename , dojoin ,
	   substr(dojoin,1,4) as year,
       substr(dojoin,6,2) as month,
       substr(dojoin,-2) as date from emp;
       
#patterns --> identify the common properties in all columns
select ename, instr(ename,' ') as position_of_space from emp;
select ename, substr(ename,1,instr(ename,' ')) as first_name from emp;
select ename , substr(ename,instr(ename,' ')) as sur_name from emp; # output has space as beginning
select ename , substr(ename,instr(ename,' ')+1) as sur_name from emp; # this is one way
select ename , trim(substr(ename,instr(ename,' '))) as sur_name from emp; #another method
# trim() --> remove the unwanted spaces in beginning or end

#COLUMN MERGES
#concatenation
#delimiter ---> (, or - or anyother) --> that diffentiates the both columns
select ename, dept, location , concat(dept,' - ',location) as department from emp;
#concat_ws --> concat with separator
select ename , dept , location,
       concat_ws(' , ',ename,dept,location) as whole_data from emp;

#only in oracle to concat
select ename ||','||dept||','||gender from emp;

#DATE AND TIME FUNCTIONS
select * from emp where day(dojoin) > 25;
select * from emp where month(dojoin) = 6;
select * from emp where year(dojoin) = 2015;
select * from emp where year(dojoin) = 2023 or year(dojoin) = 2024;
select * from emp where year(dojoin) in (2024,2025);

#QUATERLY BASIS --> in India --> April to March(Indian financial Year)
#Calendar Year --> in USA --> January to December
select * from emp where month(dojoin) in (4,5,6);  #--> 1st quarterly indian
select * from emp where day(dojoin) > 20 and year(dojoin) = 2023;

#90 days training from the date of joining
#calculate when the training is over --> DATE ARITHMETIC
select empid,ename,dojoin,adddate(dojoin,90) as training_over from emp;
select empid,ename,dojoin,subdate(dojoin,1) as subtract_date from emp;

#dual --> dummy --> used to check whether that is working
select upper('mani') from dual;
select current_date(),current_time(),now() from dual;

#to calculate employee age
select empid,ename,dobirth,year(current_date()) - year(dobirth) as age from emp;

#change date to different formats
#only last two digits in year
select empid,ename, dojoin,date_format(dojoin,'%d-%m-%y') from emp;
#full year
select empid,ename, dojoin,date_format(dojoin,'%d-%m-%Y') from emp;
#month in words
select empid,ename, dojoin,date_format(dojoin,'%d-%M-%Y') from emp;
select empid,ename, dojoin,date_format(dojoin,'%D-%M-%Y') from emp;
#adding other values inside the date
select empid,ename, dojoin,date_format(dojoin,'%d of %m-%Y') from emp;

#calculations
#NUMBER FUNCTIONS
#round function
select empid,ename,round(salary / 30 , 2) 
       as perday_salary from emp;
select round(33.36666666,2) from dual;  #dummy table
#american rounding method
select round(33.3333) as round_down , round(33.66) as round_up from dual;

select sqrt(81), power(2,11) from dual;

# CONDITIONAL EXPRESSION
SELECT EMPID,ENAME,DEPT,GENDER,SALARY,
	IF(GENDER='M',SALARY+1000,SALARY+1500) AS ALLOWNACE FROM EMP;#IF(CONDITION,TRUE,FALSE)- TWO POSSIBLITY
SELECT EMPID,ENAME,DEPT,SALARY,
	IF(GENDER='F','FEMALE','MALE') AS GENDER FROM EMP;
SELECT EMPID,ENAME,DEPT,SALARY,TYPE,
	IF(TYPE='R','REGULAR',
		IF(TYPE='C','CONTRACT',
			IF(TYPE='I','INTERN','TEMP'))) as job_type FROM EMP;
            
# TO CHECK MULITIPLE CONDITION INSTEAD OF IF
SELECT EMPID,ENAME,DEPT,SALARY,TYPE,
	CASE
		WHEN TYPE='R' THEN 'REGULAR'
        WHEN TYPE='C' THEN 'CONTRACT'
        WHEN TYPE='I' THEN 'INTERN'
        ELSE
			'TEMPORARY'
	END AS JOBTYPE FROM EMP;
    
SELECT EMPID,ENAME,DEPT,
	CASE
		WHEN GENDER ='M' THEN 'MALE' 
        ELSE 'FEMALE' 
	END AS GENDER FROM EMP; # SIMPLE CASE

SELECT NULL+1,NULL-1,NULL*1 FROM DUAL;

SELECT DEPT,LOCATION,
	CONCAT(DEPT,',',IF (LOCATION IS NULL,'NOT AVALIABLE',LOCATION)) 
    AS DEPLOC FROM EMP;

#CUSTOM ORDERING
SELECT * FROM EMP
	ORDER BY
    CASE
		WHEN DEPT='IT' THEN 1
        WHEN DEPT='ACCOUNTS' THEN 2
        WHEN DEPT='SALES' THEN 3
	END;            #DATA LABELING
    
SELECT ename, length(ename) FROM EMP ORDER BY LENGTH(ENAME);
SELECT EMPID,ENAME,DEPT,SALARY,
	IF(SALARY*12>400000,'TAX','NO TAX') AS TAXABLE FROM EMP;
    
SELECT EMPID,ENAME,LOCATION,
	CASE
		WHEN LOCATION='CHENNAI' THEN 'COROPORATE OFFICE'
        WHEN LOCATION='BANGALORE' THEN 'R&D'
        WHEN LOCATION='DELHI' THEN 'ERD'
        ELSE
			'NOT ASSIGNED'
	END AS JOBTYPE FROM EMP;
    
SELECT EMPID,ENAME,DEPT,TYPE,
	IF(TYPE='R','PERMANENT','TEMPORARY') AS JOBTYPE FROM EMP;
    
SELECT EMPID,ENAME,DEPT,SALARY,
	IF(DEPT='SALES',SALARY*20/100,
		IF(DEPT='ACCOUNTS',SALARY*10/100,SALARY*5/100)) AS BONUS FROM EMP;
               #or
select empid, ename, dept, salary,
   case
        when dept='sales' then salary*20/100
        when dept='accounts' then salary*10/100
        else
             salary*5/100
	end as bonus from emp;
    
SELECT EMPID,
	IF(DEPT='SALES',ENAME,'') AS SALES,
    IF(DEPT='ACCOUNTS',ENAME,'') AS ACCOUNTS,
    IF(DEPT='IT',ENAME,'') AS IT FROM EMP;#PIVOTING - ROW CHANGE INTO COLUMN  UNPIVOTING - COLUMN CHANGE INTO ROW  (DATA SHAPING)
SELECT EMPID,
	IF(GENDER='M',ENAME,'') AS MALE,
    IF(GENDER='F',ENAME,'') AS FEMALE FROM EMP;
    
SELECT EMPID,
	IF(GENDER='M',1,0) AS MALE,
    IF(GENDER='F',1,0) AS FEMALE FROM EMP;# ONE HOT ENCODING USED IN MACHNINE LEARNING(ML) 0's AND 1's
SELECT EMPID,
	IF(LOCATION='CHENNAI',1,0) AS CHENNAI,
    IF(LOCATION='BANGALORE',1,0) AS BANGALORE,
    IF(LOCATION='DELHI',1,0) AS DELHI FROM EMP;

# DATA POINT - USED FOR DECISION MAKING
#STATISTICAL FUNCTION
#1-AGGREGATE FUNCTION,2-ANALYTICAL FUNCTION
# AGGREGATE FUNCTION
SELECT SUM(SALARY) FROM EMP;
SELECT MAX(SALARY) FROM EMP;
SELECT * FROM EMP WHERE SALARY=60000;

# FOLLOW ON QUERY - RUNNING MORE THAN ONE QUERY
SELECT MAX(EMPID) FROM EMP;
SELECT SUM(salary) FROM EMP;
SELECT MIN(SALARY) FROM EMP;
SELECT * FROM EMP WHERE SALARY=10000;
SELECT AVG(SALARY) FROM EMP;# AVG=SUM/OBSERVATIONS
SELECT EMPID,ENAME,DEPT,SALARY,
	   SALARY-23250 AS DEVIATION FROM EMP;
SELECT COUNT(EMPID) FROM EMP;
SELECT COUNT(LOCATION) FROM EMP;
SELECT COUNT(*) FROM EMP; # NO OF ROWS
SELECT COUNT(DEPT) FROM EMP;
SELECT DISTINCT DEPT FROM EMP;# REMOVES THE DUPLICATE
select count(distinct dept) from emp; 
SELECT DEPT FROM EMP;

SELECT * FROM EMP WHERE DEPT='SALES';
SELECT SUM(SALARY) FROM EMP WHERE DEPT='SALES';
SELECT MAX(SALARY) FROM EMP WHERE DEPT='SALES';
SELECT SUM(SALARY) FROM EMP WHERE DEPT='ACCOUNTS';
SELECT SUM(SALARY) FROM EMP WHERE DEPT='IT';

#SUMMARY TABLE
SELECT DEPT,SUM(SALARY) FROM EMP GROUP BY DEPT;
# DATA VISUALIZATION USED IN SUMMARY TABLE

#hierarchiel grouping --> not in proper order --> so use order by
select dept, gender, sum(salary) from emp
	group by dept, gender
    order by dept;

#rollup --> with grand total on each
select dept, gender, sum(salary) from emp
     group by dept, gender with rollup;  #returns null value too
select dept, desig, sum(salary) from emp
     group by dept, desig with rollup;
select dept , sum(salary) from emp where dept in ('sales','IT')
     group by dept;
     
#having --> for calculated column
#where --> columns those having definition (already present in table)
select dept, sum(salary) from emp 
     group by dept having dept in ('sales','it');
select ename, dept, salary/10 as per_day_salary from emp
     having per_day_salary > 500;
select ename,dept,salary,salary/30 as per_day_sal from emp
     having salary/30 > 500;  #in oracle
select dept, sum(salary) as sum_sal from emp
     group by dept having sum_sal > 100000;

select gender,
     if(dept='sales',salary,0) as sales,
     if(dept='accounts',salary,0) as accounts,
     if(dept='it',salary,0) as it from emp; #pivoting
select gender,
     sum(if(dept='sales',salary,0)) as sales,
     sum(if(dept='accounts',salary,0)) as accounts,
     sum(if(dept='it',salary,0)) as it from emp group by gender;
     
#summarizing pivot table --> clustered chart
#copy and paste the output table in excel
#then drag and select all the columns in excel
#then, in insert section select the charts that you need

select dept,
      sum(salary) as dept_sum,
      max(salary) as dept_max,
      min(salary) as dept_min,
      count(salary) as dept_count
      from emp group by dept;

# FEATURE ENGINEERING --> analyzing the existing data and creating the new calculated columns
# feature --> columns
select empid,ename,dept,salary,salary/30 as per_day,salary*12 as per_annum,
      year(current_date()) - year(dobirth) as age,
      year(current_date()) - year(dojoin) as experience,
      salary - 23750 as deviation from emp;  
#deviation --> based on average
select empid,ename,dept,salary,salary/30 as per_day,salary*12 as per_annum,
      year(current_date()) - year(dobirth) as age,
      year(current_date()) - year(dojoin) as experience,
      salary - 23750 as deviation from emp having age > 40; #having--> one way--> onlyin MySQL

#product engineering
# view --> storing the query(command) in server    
       # no lengthier command need to rewritten
       # execute as table
       #stored in server as a object, so it share to other, gives user access to that
       #less complexity
       #data secirity --> used to show only the needed data for everyone
#create --> create new object --> followed by type of the object
create view emp_feature_eng as
      select empid,ename,dept,salary,salary/30 as per_day,salary*12 as per_annum,
      year(current_date()) - year(dobirth) as age,
      year(current_date()) - year(dojoin) as experience,
      salary - 23750 as deviation from emp; 
select * from emp_feature_eng;
select * from emp_feature_eng where age>40;
drop view empsales;

create view empsales as 
    select * from emp where dept = 'sales';
select * from empsales;

alter view emp_feature_eng as
      select empid,ename,dept,salary,salary/30 as per_day,salary*12 as per_annum,
      year(current_date()) - year(dobirth) as age,
      year(current_date()) - year(dojoin) as experience,
      salary - 23750 as deviation,
      case 
          when month(dojoin) in (4,5,6) then 'QTR 1'
          when month(dojoin) in (7,8,9) then 'QTR 2'
          when month(dojoin) in (10,11,12) then 'QTR 3'
          when month(dojoin) in (1,2,3) then 'QTR 4'
	  end as hire_quater
      from emp; 
select * from emp_feature_eng;
select distinct hire_quater from emp_feature_eng where experience > 4;
drop view emp_feature_eng;

# follow-on queries --> combination of two quries to retrive one data
select max(salary) from emp;
select * from emp where salary = 60000; #static query/expression

#SUB QUERIES -->parent queries + child queries
-- Dynamic expressions --> single query solutions
select * from emp where salary = (select max(salary) from emp); -- () to prioritize
select * from emp where dojoin = (select max(dojoin) from emp); -- recently join
select * from emp where salary < (select max(salary) from emp)
       and salary > (select min(salary) from emp);
select * from emp where salary > (select avg(salary) from emp);
select empid,ename,desig,salary,
      salary -(select avg(salary) from emp) as deviation from emp;

-- single row query / scalar query --> aggregate function's output (one row, one column)
select avg(salary) from emp;
-- multi row query / vector query --> one column, multiple rows
select dept from emp;
-- Multi column query / tensor query --> multiple rows, multple columns
select * from emp;

select * from emp where salary = (select salary from emp); -- error
select * from emp where dept = (select dept from emp where empid = 105); -- relative data
-- correlated sub queries
select * from emp as a where salary = 
     (select max(salary) from emp where dept = a.dept);  -- chance for changing the order in output

# row construct
select * from emp where (dept,salary) = ('sales',38000);
-- select * from emp where (dept,salary) =
--       (select dept,max(salary) from emp group by dept); --> inner query is tensor query, return a complete one table, so use 'in'

# multi column subquery / tensor subqueries --> row by row comparison
select * from emp where (dept,salary) in
      (select dept,max(salary) from emp group by dept);

-- inline views
select * from (select empid,ename,desig,salary / 30 perday from emp) 
      as perday_table where perday > 500; -- or
# COMMON TABLE EXPRESSIONS - CTE
with perday_table as -- cte is temporary, deleted after the query is executed
      (select empid,ename,desig,salary/30 as perday from emp)
select * from perday_table where perday > 500;

with cte as
      (select empid,ename,desig,salary,salary/30 as perday from emp)
select empid,ename,salary,salary+perday*2 as withbonus from cte;

#SUBQUERY
select empid,ename,dept,salary,salary-(select avg(salary) from emp) as sal from emp;

# WINDOW FUNCTIONS
select empid,ename,dept,salary,avg(salary) over(),salary-avg(salary) over() from emp;
select empid,ename,dept,salary,sum(salary) over() as sal_exp,
       salary / sum(salary) over()*100 as sal_percent_person from emp;
select empid,ename,dept,salary,sum(salary) over() as sal_exp,
       concat(round(salary / sum(salary) over()*100,2),'%') as percent from emp;
-- observation / sum * 100  (or) low / high * 100
select empid,ename,dept,salary,sum(salary) over(),
      sum(salary) over(order by empid) as running_total from emp;  -- like cummulative frequency
select empid,ename,dept,salary,sum(salary) over(order by dept) from emp;
select empid,ename,dept,salary,sum(salary) over(partition by dept) from emp; -- summary table + details eg: empid,ename,dept,salary expenses
select dept,sum(salary) from emp group by dept; -- summary table eg: dept,salary expenses
select empid,ename,dept,salary,
       sum(salary) over() as sal_exp,
       sum(salary) over(partition by dept) as dept_exp,
       max(salary) over() as high_sal,
       max(salary) over(partition by dept) as dept_max,
       min(salary) over() as min_sal,
       min(salary) over(partition by dept) as dept_min,
       avg(salary) over() as avg_sal,
       avg(salary) over(partition by dept) as dept_avg,
       count(salary) over() as emp_count,
       count(salary) over(partition by dept) as dept_emp_count from emp; -- decriptive table --> statistical overview --> Exploratory Descriptive Analysis(EDA)
# aggregate function is executed only once, & repeated to all other
# summary value + details

-- AGGREGATE FUNCTIONS --> not used in unordered data
select empid,ename,dept,salary,rank() over(order by salary) as ranking from emp;
select empid,ename,dept,salary,dense_rank() over(order by salary) as dense_ranking from emp;
select empid,ename,dept,salary,dense_rank() over(order by salary desc) as dense_ranking from emp;
-- labelling --> understanding the grouping 
-- dense_rank() --> always rank 1 for 1st row

-- **** nth solution 
# top N
with cte as(
select empid,ename,dept,salary,dense_rank() over(order by salary desc) as salrank from emp)
select * from cte where salrank<=3;
# bottom N
with cte as(
select empid,ename,dept,salary,dense_rank() over(order by salary desc) as salrank from emp)
select * from cte where salrank > (select max(salrank) - 3 from cte);

create table yearsales (repid int,quarter int,qtrsales numeric(10,2));
insert into yearsales values(101,1,200000),(102,1,30000),(103,1,25000);
insert into yearsales values(101,2,250000),(102,2,70000),(103,2,15000);
insert into yearsales values(101,3,245000),(102,3,29000),(103,3,40000);
insert into yearsales values(101,4,265000),(102,4,56000),(103,4,32000);
select * from yearsales order by repid; 

# lead() --> after time period
#lag() --> before time period

select repid,quarter,qtrsales, lag(qtrsales) over(partition by repid order by repid) 
     as prev_qtr from yearsales;
with cte as(
select repid,quarter,qtrsales, lag(qtrsales) over(partition by repid 
     order by repid) as prev_qtr from yearsales)
     select repid,quarter,qtrsales,qtrsales-prev_qtr as performance from cte;

select repid,quarter,qtrsales, lead(qtrsales) over(partition by repid order by repid) as after_qtr from yearsales;
with cte as(
select repid,quarter,qtrsales, lead(qtrsales) over(partition by repid 
      order by repid) as after_qtr from yearsales)
      select repid,quarter,qtrsales,qtrsales-after_qtr as performance from cte;

#SQL --> uses relational algebra
# 1 condition = 1 expression
#result set is always unordered
#clustering --> one table data is stored in different disks
#chronological order --> datetime order
#projections --> retriving only needed columns