create database retail_analytics;
use retail_analytics;
select * from fnp;
describe fnp;
select count(*) from fnp;

-- 1> KPI
select count(distinct Order_Id) as Total_Orders,
count(distinct Customer_Id) as Total_Customers, 
sum(Quantity) as Total_Quantity_Sold,
concat(format(sum(Total_Revenue)/1000000,2),"M")as Total_Revenue,
concat(format(avg(Total_Revenue)/1000,0),"K") as Avg_Revenue from fnp;

-- 2> Monthly Sale
select Month,sum(Quantity) as Quantity_Sold,concat(format(sum(Total_Revenue)/1000000,2),"M") as Monthly_Sale from fnp group by Month order by field(Month,"January","February","March","April","May","June","July","August","September","October","November","December") asc;

-- 3> Top 10 Selling Products 
select Product_Name,concat(format(sum(Total_Revenue)/1000000,2),"M") as Total_sale,sum(Quantity) as Quantity_Sold,row_number() over (order by sum(Total_Revenue)desc) as Product_Rank from fnp group by Product_Name limit 10;
-- select Product_Name,sum(Quantity) as Quantity_Sold,sum(Total_Revenue) as Total_sale,row_number() over (order by Product_Name,Quantity_Sold) as Product_Rank from (select distinct Product_Name from fnp) as Products;

-- 4> Category wise Sale
select Category,concat(format(sum(Total_Revenue)/1000000,2),"M") as Total_sale,sum(Quantity) as Quantity_Sold from fnp group by Category order by Total_sale desc;

-- 5> Top Customers By Revenue & Order
select Customer_Id,format(sum(Total_Revenue)/1,0)as Total_Sale,count(Order_Id) as Total_Orders,row_number() over(order  by count(Order_Id)desc) as Customer_Rank from fnp group by Customer_Id limit 10 ;

-- 6> Average Order value
select Order_Id,format(avg(Total_Revenue)/1,0) as Avg_Sale,format(sum(Total_Revenue)/1,0) as Total_Sale from fnp group by Order_Id;

-- 7> Top 10 Orders by Revenue
select Order_Id,format(sum(Total_Revenue)/1,0) as Total_Sale from fnp group by Order_Id order by Total_Sale desc limit 10;

-- 8> Category wise Order Distribution
select Category,count(distinct Order_Id) as Total_Order,concat(format(sum(Total_Revenue)/1000000,2),"M") as Total_Sale from fnp group by Category order by Total_Order desc;

-- 9> Revenue Contribution By Product Category
select Category,concat(round(sum(Total_Revenue) *100 /(select sum(Total_Revenue) from fnp),2),"%") as Revenue_Distribution from fnp group by Category Order by Revenue_Distribution desc;

-- 10> Low Stock & Reorder Analysis
select distinct Product_Name,Stock_Quantity,Reorder_Level,Stock_Status from fnp where Stock_Status='Low_Stock' order by Stock_quantity asc;