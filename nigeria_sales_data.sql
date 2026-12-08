CREATE DATABASE NIGERIA_SALES_data;

use NIGERIA_SALES_data;
go
select *
from dbo.nigerian_retail_sales_dataset;

use NIGERIA_SALES_data;
GO
select SUM(Total_Sales_NGN) As Total_sales,
SUM(Profit_NGN) As total_profit
from dbo.nigerian_retail_sales_dataset;

SELECT
Product_Category,
SUM(Quantity_Sold) as Total_quantity_sold
from dbo.nigerian_retail_sales_dataset
group by Product_Category
order by Total_quantity_sold Desc;

SELECT
Business_Type,
SUM(Profit_NGN) as Total_Profit
from dbo.nigerian_retail_sales_dataset
group by Business_Type
order by Total_Profit Desc;

select
Business_Type,
SUM(Stock_on_Hand) as Total_stock
from dbo.nigerian_retail_sales_dataset
group by Business_Type
order by Total_stock DESC;

select
Business_Type,
SUM(Was_Stockout) as Total_stock_outs
from dbo.nigerian_retail_sales_dataset
group by Business_Type
order by Total_stock_outs DESC;

SELECT DISTINCT (Was_stockout)
from dbo.nigerian_retail_sales_dataset;

SELECT 
Product_Name,
SUM(Quantity_Sold) as Total_quantity_sold
from dbo.nigerian_retail_sales_dataset
group by Product_Name
order by Total_quantity_sold desc;

select
State,
SUM(Total_Sales_NGN) As Total_sales
from dbo.nigerian_retail_sales_dataset
group by State
order by Total_Sales DESC;

select
State,
Product_Name,
SUM(Total_Sales_NGN) As Total_sales
from dbo.nigerian_retail_sales_dataset
group by State, Product_Name
order by Total_Sales DESC;

select
Product_Name,
SUM(Profit_NGN) As Total_profit_made_by_product
from dbo.nigerian_retail_sales_dataset
group by Product_Name
Order by Total_profit_made_by_product Desc;

select
State,
SUM(Profit_NGN) As Total_Profit_Made_by_States,
SUM(Total_Sales_NGN) As Total_sales
from dbo.nigerian_retail_sales_dataset
group by State  
order by Total_Profit_Made_by_States desc;

SELECT 
MONTH([Date]) As Sales_Month,
SUM(Total_Sales_NGN) As Total_Monthly_Sales
from dbo.nigerian_retail_sales_dataset
group by Month(Date)
order by Total_Monthly_Sales desc;

select
product_name,
MAX(Stock_On_Hand) As Stock_With_the_highest_stock,
Sum(Total_Sales_NGN) As Total_Sales
From dbo.nigerian_retail_sales_dataset
group by Product_Name
Order by Stock_with_the_highest_stock desc;

Select
Business_Type,
SUM(Total_Sales_NGN) As Total_Sales,
SUM(Profit_NGN) As Total_Profit,
(
SUM(Profit_NGN)*100/
NULLIF(SUM(Total_Sales_NGN),0)) As Profit_Margin_Percentage
from dbo.nigerian_retail_sales_dataset
group by Business_Type
order by Profit_Margin_Percentage desc;


Select
Product_Name,
SUM(Total_Sales_NGN) As Total_Sales,
SUM(Profit_NGN) As Total_Profit,
(
SUM(Profit_NGN)*100/
NULLIF(SUM(Total_Sales_NGN),0)) As Profit_Margin_Percentage
from dbo.nigerian_retail_sales_dataset
group by Product_Name
order by Profit_Margin_Percentage desc;
