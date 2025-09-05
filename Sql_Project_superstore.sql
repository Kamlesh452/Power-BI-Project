create database Project;
use project;

select * from superstore;

show columns from superstore;

-- Retreive all the records of superstore data
select * from superstore;

-- Number of rows
select count(*) from superstore;

-- get the unique ship Mode

select distinct `Ship Mode` from superstore;


-- count how many orders were placed
select count(distinct `Order ID`) from superstore;

-- Show total sales per category
select Category, round(sum(Sales),2) as Total_sales
from superstore
group by Category;

-- List all customers from California
select distinct `Customer Name` from superstore
where State = 'California';

-- Find the total no of unique customers
select count(distinct `Customer ID`) as unique_costomers from superstore;

-- what is the total profit for the 'Chairs' sub-category
select round(sum(Profit),2)as total_profit from superstore
where `Sub-Category` = "Chairs";

-- Show top 5 products by sales
select `Product Name` , sum(Sales) as Total_Sales
from superstore
group by `Product Name`
order by Total_Sales desc
limit 5;

-- Find the earliest and latest order date
select min(`Order Date`) as Earliest_order_date,
max(`Order Date`) as Latest_Order_Date
from superstore;


-- Average discount per region
select Region, avg(Discount) as avg_discount
from superstore
group by Region;

-- state with highest total sales
select State, sum(Sales) as Total_sales
from superstore
group by State
order by Total_sales desc
limit 1;

-- Total quantity of products sold per sub-category
select `Sub-Category`, sum(Quantity) as total_quantity 
from superstore 
group by `Sub-Category`;

-- List customers with more than 2 order
select `Customer ID` , `Customer Name`, count(distinct `Order ID`) as Orders from superstore
group by `Customer ID` , `Customer Name`
having orders > 2;

-- Number of orders shipped using `Second Class
select count(distinct `Order id`) as second_class_order
from superstore
where `Ship Mode` = "Second Class";

-- Top 3 sub categories by profit in each category
select * from(
select Category, `Sub-Category`, sum(Profit) as Total_Profits,
rank() over (partition by Category order by sum(Profit) desc) as Rk
from superstore
group by Category, `Sub-Category`) as Ranked_subs
where Rk <= 3;


-- Find orders with negative profit
select `Order Id`, `Product Name`, Profit
from superstore
where Profit <0;

-- Cities where more than 10000 of sales Happened
select City, sum(Sales) as City_sales
from superstore
group by City
having City_sales > 10000;

-- Find the products with zero profit but non zero sales
select `Product Name`,Sales, Profit
 from superstore
 where Profit = 0 and Sales >0;

 -- Sub-categories where discount was always 0.
 select `Sub-Category`
 from superstore
 group by `Sub-Category`
 having max(Discount)=0;


-- Rank customers by Profit in each region
select * from(
select Region, `Customer Name`, sum(Profit) as Total_profit,
rank() over (partition by Region order by sum(Profit) desc) as Rk
from superstore
group by Region,`Customer Name`) as Region_Customer;



