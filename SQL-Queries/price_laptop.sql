use mydb;

#selecting the imported table
select * from pricelap;

select * from pricelap where brand = 'dell';

#Pattern Search
#LIKE keyword  --> meta instructions --> instructions + conditions
select * from pricelap where PRODUCT_DESCRIPTION like '%FHD%';
select * from pricelap where PRODUCT_DESCRIPTION like 'HP%';
select * from pricelap where PRODUCT_DESCRIPTION like '%ssd';

select * from pricelap where PROCESSOR like '%1_th%';

#REGULAR EXPRESSION  --> pattern search
select * from pricelap where product_description regexp 'fhd';
select * from pricelap where product_description regexp '^new';# ^-->carat symbol(initial)
select * from pricelap where product_description regexp 'ram$'; # $-->end 
select * from pricelap where processor regexp '1.th'; # . --> instead of underscore purpose










