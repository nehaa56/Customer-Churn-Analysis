show databases;

create database churndb;

use churndb;
show tables;
select * from customer_churn;

-- Total Customers
select count(*) from customer_churn;

-- Total  Churn Customers
select count(*) from customer_churn 
where churn="yes";

-- Churn Rate
select
round(
sum(case when churn='yes' then 1 else 0 end)*100/
count(*),2)
as Churn_Rate
from customer_churn;

-- Average Monthly Charges
select avg(Monthly_Charges)
from customer_churn;

-- Average Tenure
select avg(Tenure_Months)
from customer_churn;

-- Churn by Contract Type
select contract_type , count(*) as Customers
from customer_churn
group by contract_type;

-- Churn by Internet Service
select Internet_Service ,
count(*) as Customers
from customer_churn
group by Internet_Service;


-- Churn by State
select State ,
count(*) 
from customer_churn
where churn='Yes'
group by State
order by 2 desc;


-- Payment Method Wise Customers
select Payment_Method ,
count(*)
from customer_churn
group by Payment_Method;

-- Subscription Type Wise Customers
select Subscription_Type ,
count(*)
from customer_churn
group by Subscription_Type;


-- Highest Revenue States
select state,
sum(Total_charges) as State_charges
from customer_churn
group by state
order by 2 desc;

-- Average Charges by Contract
select Contract_Type,
avg(Monthly_Charges)
from customer_churn
group by Contract_Type;

-- Senior Citizen Churn
select Senior_Citizen ,
count(*) 
from customer_churn
where churn='Yes'
group by Senior_Citizen;


-- Top 10 High Value Customers
select Customer_Name,
Customer_Value
from customer_churn
order by Customer_Value desc
limit 10;

-- Customers without Tech Support
select *
from customer_churn
where Tech_Support='No';