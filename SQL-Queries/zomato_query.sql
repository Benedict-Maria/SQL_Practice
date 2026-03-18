use mydb;

DROP TABLE IF EXISTS zomato;
DROP TABLE IF EXISTS blinkit;

CREATE TABLE zomato (
    order_id INT PRIMARY KEY,
    customer_id INT,
    customer_name VARCHAR(50),
    order_date DATE,
    order_value DECIMAL(8,2));

INSERT INTO zomato VALUES(101, 1, 'Rahul', '2025-01-05', 450.00),
(102, 2, 'Sneha', '2025-01-10', 520.00),
(103, 3, 'Arjun', '2025-02-03', 330.00),
(104, 4, 'Divya', '2025-02-15', 610.00),
(105, 5, 'Neha', '2025-01-12', 200.00),
(106, 5, 'Neha', '2025-02-18', 250.00),
(107, 6, 'Kiran', '2025-01-20', 500.00),
(108, 6, 'Kiran', '2025-02-22', 700.00);

CREATE TABLE blinkit (
    order_id INT PRIMARY KEY,
    customer_id INT,
    customer_name VARCHAR(50),
    order_date DATE,
    order_value DECIMAL(8,2));

INSERT INTO blinkit VALUES(201, 2, 'Sneha', '2025-02-10', 180.00),
(202, 7, 'Ravi', '2025-02-13', 550.00),
(203, 8, 'Priya', '2025-01-17', 320.00),
(204, 5, 'Neha', '2025-01-25', 400.00),
(205, 5, 'Neha', '2025-02-05', 350.00),
(206, 6, 'Kiran', '2025-01-09', 300.00),
(207, 6, 'Kiran', '2025-02-20', 600.00);

INSERT INTO blinkit VALUES
(208, 9, 'Manoj', '2025-02-14', 470.00);

select * from zomato;
select * from blinkit;

#SET THEOREM
#except --> difference --> shows unmatched data
select customer_id, customer_name from zomato
except
select customer_id, customer_name from blinkit;

select customer_id, customer_name from blinkit
except select customer_id, customer_name from zomato;

select customer_id, customer_name from zomato
intersect select customer_id, customer_name from blinkit;

select customer_name,sum(order_value) as total_order_value from zomato
       group by customer_name;
       
#DATA AGGREGATION --> joining multiple tables into one, for analysis --> row aggregation & column aggregation
#--> view is created bcz, the out put of below query is calculated column, so can't able to do where, group by directly
create view eternal as 
select * from zomato
union select * from blinkit;

select * from eternal;

select customer_id,sum(order_value) from eternal
       group by customer_id with rollup; #rollup--> give total , subtotal
select month(order_date),sum(order_value) from eternal
       group by month(order_date);
select * from eternal where month(order_date) = 2;
select * from eternal where month(order_date) = 1
except select * from eternal where month(order_date) =2;
select month(order_date) as salemonth, sum(order_value) from eternal
       group by salemonth having salemonth = 1;

#UNION --> avoid duplicates(in all columns that should same)
#entire table is set, every element is tuple
select * from eternal
union select * from eternal;
select * from eternal
union all select * from eternal; #if need duplicates also














