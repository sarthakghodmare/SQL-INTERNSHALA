select * from mall_customers where Genre= 'Male' or CustomerID= 1500;
select 1+2;
#arithmatic
select (5-1) *(1+2);
#Precendence

#pemdas
#paranthesis
#expontenital
#multiplication
#division
#add
#sub

#comparison
select * from mall_customers where Genre= 'Male';

#logical 
select * from insurance where smoker  IN ('yes');
select * from mall_customers where Genre= 'Male' or CustomerID= 1500;


select * from mall_customers where Age In (20,21,22);
select * from mall_customers where Age NOT In (20,21,22);

select * from mall_customers where Genre Like 'M%';
select * from mall_customers where Genre Not Like 'M%';

select * from insurance where region like '__u%';

select * from insurance where bmi between 20 and 30;

select * from insurance where bmi is null;
select * from insurance where bmi is not null;

select * from insurance where bmi <> 24.415;

select distinct sex from insurance  ;
select distinct region from insurance  ;

#order by

use employess;
select * from employees;
select first_name,salary from employees order by salary desc;

select  first_name, last_name from employees order by first_name asc ,last_name desc;

#group by
select * from titanic;

select embark_town as town ,sex as gender,count(Passenger_No) as passengers
from titanic
group by embark_town ,sex
order by passengers desc;

#having
select deck,sum(fare) as total_fare
from titanic
group by deck
having total_fare >150000
order by total_fare asc;

select DECK_NUMBER ,avg(age) as avg_age
from titanic
where fare > 30000
group by DECK_NUMBER
having avg_age >30
order by avg_age desc;

#limit offset
select flight_id,airline,fare from airlinedata
order by fare desc limit 3;

select * from airlinedata
where source ="Delhi"
order by booking_date
limit 5 offset 3;

select Region from customers where Balance >50000 group by Region having count(*) >5;

use employess;
select * from  employees;
#inset statement for specfic columns
insert into employees(employee_id,first_name,last_name,salary) values (207,'Alias' ,'gill',40000);

#inset statement for all columns
insert into employees values(208,'steve' ,'job ','sar@gamil.com','200-11-444','23-09-25',12,50000,102,10);

#update statement
update employees
set first_name = 'Sarthak',last_name='ghodmare',salary=500000 where employee_id=100;

update employees
set salary=60000 where employee_id =101;

update employees
set salary=90000 where department_id =6;

update employees
set salary=30000;
rollback;
select * from  employees;
rollback;
#delete
delete from employees where department_id=9;
rollback;
delete  from employees;
rollback;

#truncate,delete,drop
delete from employees where department_id=9;
rollback;
truncate table employees;
rollback;#not aplicabale in truncate
drop table employees;
#count
select * from airlinedata;
select count(*) from airlinedata;
select count(distinct destination) from airlinedata;
#max and min sum
select sum(distinct fare) from airlinedata;

select max(distinct fare) from airlinedata;

select min(distinct fare) from airlinedata;
#avg
select round(avg(distinct fare),0) 	 from airlinedata;

select * from employees
where employee_id in (select employee_id from employees where salary >8000);

select first_name,last_name,salary from employees where salary>
 (select avg(salary) from employees );
 
create view high_earners as 
select first_name,last_name ,email,salary
 from employees
 where salary> 10000;

select * from high_earners;

#views
create view no_of_emp as
select department_id ,count(*) as emp_coumt
from employees
group by department_id;
select * from no_of_emp;


#store procedure
DELIMITER //
create procedure emp_details(in dept_id int)
BEGIN
	select * from employees where department_id =dept_id;
END //
DELIMITER ;
call emp_details(9);

DELIMITER //
create procedure emp_sal_update(in emp_id int,new_sal decimal (10,2))
BEGIN
	update employees set salary=new_sal where employee_id=emp_id;
END //
DELIMITER ;
call emp_sal_update(101,30000.00);

select first_name,last_name ,salary,
case
when salary > 15000 then 'eligible for bonus'
else 'no bonus'
end as bonus_level
from employees;


select * from employee;

#group by

select dep_name,max(salary) from employee 
group by dep_name;

#pARTION 

select *,max(salary) over  (partition by dep_name) as max_sal
from employee order by salary desc;


select * from employee;
#rank()
select *, rank() over (partition by dep_name order by salary desc) as rmk
from employee;

#denserank()
select *, dense_rank() over (partition by dep_name order by salary desc) as rmk
from employee;

#rownumber
select * ,row_number() over (partition by dep_name ) AS RANKK FROM employee;
select * ,row_number() over (partition by dep_name order by salary desc) AS RANKK FROM employee;

#lead
select *, lead(salary) over (partition by dep_name order by salary desc) as next_row_salary
from employee;

#lead offeset
select *, lead(salary,2) over (partition by dep_name order by salary desc) as next_row_salary
from employee;

#lag()
select * ,lag(salary) over (partition by dep_name order by salary) as previous_emp_salary
from employee;

select * ,lag(salary,2) over (partition by dep_name order by salary) as previous_emp_salary
from employee;

#cte
with high_sal_employees as
(select * 
from employee
where salary >15000)
select * from high_sal_employees;

use employess;
select * from employees;

with manager_id_100 as
(select employee_id,first_name,last_name,manager_id
from employees
where manager_id= 100)
select * from manager_id_100;

select * from manager_id_100;

#temporary table

create temporary table manager_103 as
select employee_id , first_name ,last_name,manager_id	
from employees
where manager_id =103;
select * from manager_103;
