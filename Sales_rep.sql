--4. SALES REPRESENTATIVE PERFORMANCE
--KPI's

--Top 1 Revenue By Representative 
select
	Top 1
	sales_Rep,
	concat(Round(SUM(sales_amount) / 10000.00,2),'M') as total_Revenue
from
	sales_data
group by
	Sales_Rep
order by
	total_Revenue desc;

-- Top 1 Profit by Representative
Select
	top 1
	sales_rep,
	concat(round(SUM((Unit_Price - Unit_Cost) * Quantity_Sold) / 10000.00,2),'M') as total_profit
from
	sales_data
group by
	Sales_Rep
order by
	total_profit DESC;

--Top 1 Transactions by Representative
select
	sales_rep,
	COUNT(distinct Product_ID) as total_orders
from
	sales_data
group by
	Sales_Rep
order by
	total_orders desc;

--Quantity Sold by Representative
select
	top 1
	sales_rep,
	sum(quantity_sold) as total_orders
from
	sales_data
group by
	Sales_Rep
order by
	total_orders desc;

--Total Sales by Representative
select
	sales_Rep,
	concat(Round(SUM(sales_amount) / 10000.00,2),'M') as total_Revenue
from
	sales_data
group by
	Sales_Rep
order by
	total_Revenue desc;

--Total Profit by Representative
Select
	sales_rep,
	concat(round(SUM((Unit_Price - Unit_Cost) * Quantity_Sold) / 10000.00,2),'M') as total_profit
from
	sales_data
group by
	Sales_Rep
order by
	total_profit DESC;

--Highest Average Order Value (AOV)
select
  Sales_Rep,
    ROUND(
        sum(Sales_Amount) * 1.0 /
        count(distinct Product_ID),
        2
    ) AS Avg_Order_Value
from
	sales_data
group by 
	Sales_Rep
order by
	Avg_Order_Value desc;

--Highest Profit Margin Representative
select
	sales_rep,
	ROUND(
		sum((unit_price - unit_cost) * quantity_sold) * 100.0 /
		SUM(Sales_Amount),
		2
		) as profit_margin_percentage
from
	sales_data
group by
	Sales_Rep
order by
	profit_margin_percentage desc;

--Compare Representative Performance Across Regions
select
    Region,
    Sales_Rep,
    concat(Round(sum(Sales_Amount) / 100000.00,2),'M') as Revenue,
    concat(Round(sum((Unit_Price - Unit_Cost) * Quantity_Sold) / 100000.00,2),'M') as Profit,
    sum(Quantity_Sold) as Quantity_Sold
from Sales_Data
group by Region, Sales_Rep
order by Region, Revenue desc;