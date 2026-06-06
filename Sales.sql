--SALES PERFORMANCE ANALYSIS PROJECT

--Creating Database
create database Sales

--change a Database
use Sales;

--import Data from excel file & View Data

select * from [sales_data];

--Checking Duplicates
SELECT
    [Product_ID]
    Sale_Date,
    Sales_Rep,
    Region,
    Sales_Amount,
    Quantity_Sold,
    Product_Category,
    Unit_Cost,
    Unit_Price,
    Customer_Type,
    Discount,
    Payment_Method,
    Sales_Channel,
    Region_and_Sales_Rep,
    COUNT(*) AS Duplicate_Count
FROM sales_data
GROUP BY
    Product_ID,
    Sale_Date,
    Sales_Rep,
    Region,
    Sales_Amount,
    Quantity_Sold,
    Product_Category,
    Unit_Cost,
    Unit_Price,
    Customer_Type,
    Discount,
    Payment_Method,
    Sales_Channel,
    Region_and_Sales_Rep
HAVING COUNT(*) > 1;

--1.SALES PERFORMANCE
-- KPI's
--Total_Revenue
select 
	concat(Round(SUM(sales_amount)/100000.0,2),'M') as total_revenue
from 
	[Sales_data];

--Total_Transactions
select 
	COUNT(*) as Total_transactions
from 
	[sales_data];

--Average Order Value
select
	round(sum(sales_Amount) / count(*),2) as Average_Order_Value
from
	[sales_data];

--Quarterly Sales Revenue
SELECT
    DATEPART(QUARTER, Sale_Date) AS Quarter,
    concat(round(SUM(Sales_Amount) / 100000.00,2), 'm') AS Revenue
FROM Sales_data
GROUP BY DATEPART(QUARTER, Sale_Date)
ORDER BY Quarter;

--Month with Lowest Sales
select 
	top 1 
	DATENAME(month, sale_Date) as Month_Name,
	concat(round(SUM(sales_Amount) / 100000.00,2),'M') as Revenue
from 
	sales_data
group by 
	datename(Month, sale_Date), Month(Sale_Date)
order by
	Revenue;

--Monthly Sales Trend
select
	year(sale_Date) as Year,
	DATENAME(Month, Sale_Date) as Month_Name,
	concat(round(SUM(Sales_Amount) / 100000.0,2),'M')  As Revenue
from 
	sales_data
group by 
	YEAR(sale_date),
	MONTH(sale_date),
	DATENAME(Month, Sale_Date)
order by
	Year,
	MONTH(sale_date);

--Quarterly Sales Trend
select
	YEAR(sale_Date) as Year,
	CONCAT('Q', datepart(quarter, sale_date)) as quarter,
	concat(round(SUM(sales_Amount) / 1000000.0,2),'M') as revenue
from
	sales_data
group by
	YEAR(sale_Date),
	DATEPART(quarter, sale_date)
order by
	year,
	DATEPART(quarter, sale_Date);

--Month-Over-Month Growth Rate(%)
WITH MonthlySales AS
(
    SELECT
        YEAR(Sale_Date) AS Year,
        MONTH(Sale_Date) AS Month_No,
        SUM(Sales_Amount) AS Revenue
    FROM Sales_Data
    GROUP BY YEAR(Sale_Date), MONTH(Sale_Date)
)
SELECT
    Year,
    Month_No,
    Revenue,
    LAG(Revenue) OVER(ORDER BY Year, Month_No) AS Previous_Month_Revenue,
    ROUND(
        (
            (Revenue - LAG(Revenue) OVER(ORDER BY Year, Month_No))
            * 100.0
        )
        /
        NULLIF(LAG(Revenue) OVER(ORDER BY Year, Month_No),0)
    ,2) AS Growth_Percentage
FROM MonthlySales;

--Day Wise Revenue
select
    Sale_Date,
    SUM(Sales_Amount) AS Revenue
from Sales_Data
group BY Sale_Date
order BY Revenue desc;

--Day Wise Highest Revenue
select
	top 1
    Sale_Date,
    concat(round(SUM(Sales_Amount) / 10000.0,2),'M') AS Revenue
from Sales_Data
group BY Sale_Date
order BY Revenue desc;