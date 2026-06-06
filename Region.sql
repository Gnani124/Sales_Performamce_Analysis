--3. REGIONAL PERFORMANCE

--KPI's
--Sales By Region
select
	top 1
	region,
	concat(round(SUM(sales_amount) / 10000.00,2),'M')as total_sales
from
	sales_data
group by
	Region
order by
	total_sales desc;

-- Quantity Sold By Region
select
	region,
	SUM(quantity_sold) as total_sold
from
	sales_data
group by
	Region
order by
	total_sold desc;

--Profit by Region
select
	top 1
    Region,
    Concat(Round(SUM((Unit_Price - Unit_Cost) * quantity_sold) / 100000.00,2),'M')  as total_profit
from 
	Sales_Data
group by
	Region
order by
	Total_Profit desc;

--Region Wise Contribution % Sales
SELECT
    Region,
    ROUND(
        SUM(Sales_Amount) * 100.0 /
        (SELECT SUM(Sales_Amount) FROM Sales_Data),
        2
    ) AS Region_Contribution_Percentage
FROM 
	Sales_Data
GROUP BY
	Region
ORDER BY
	Region_Contribution_Percentage DESC;

--Region Analysis Report
SELECT
    Region,
    SUM(Sales_Amount) AS Total_Sales,
    SUM((Unit_Price - Unit_Cost) * Quantity_Sold) AS Total_Profit,
    SUM(Quantity_Sold) AS Total_Quantity_Sold,
    ROUND(
        SUM(Sales_Amount) * 100.0 /
        (SELECT SUM(Sales_Amount) FROM Sales_Data),
        2
    ) AS Sales_Contribution_Percentage
FROM Sales_Data
GROUP BY Region
ORDER BY Total_Sales DESC;

--Monthly Sales Trend by Region
select
	Region,
	YEAR(Sale_Date) as sales_Year,
	MONTH(Sale_Date) as sales_Month,
	concat(round(sum(sales_amount) / 10000.00,2),'M') as total_sales
from
	sales_data
group by
	Region,
	YEAR(sale_date),
	MONTH(sale_date)
order by
	sales_Year,
	sales_Month,
	Region;

--Which Region Provides the Highest Discounts
select
	region,
	SUM(Discount_New) as total_discount
from
	sales_data
group by
	Region
order by
	total_discount desc;

--Which Region Has the Highest Average Order Value
SELECT
    Region,
    ROUND(
        SUM(Sales_Amount) / COUNT(DISTINCT Product_ID),
        2
    ) AS Average_Order_Value
FROM Sales_Data
GROUP BY Region
ORDER BY Average_Order_Value DESC;




