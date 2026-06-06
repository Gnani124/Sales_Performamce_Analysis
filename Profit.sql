--2. PROFITABILITY ANALYSIS

--KPI's
--Total Profit
select
	Concat(Round(SUM((Unit_Price - Unit_Cost) * quantity_sold) / 1000000.00,2),'M')  as total_profit
from 
	sales_data;

--Total Cost Incurred
select 
	Concat(Round(SUM(unit_cost * quantity_sold) / 1000000.00,2),'M') as Total_Cost
from
	sales_data;

--Overall Profit Margin
select
	ROUND(
		(sum((unit_price - unit_cost) * quantity_sold) * 100.0) /
		SUM(unit_price * quantity_sold),
		2
		) as profit_margin
from
	sales_data;

--Charts
--Region with Highest Profit
select
	region,
	Concat(Round(SUM((Unit_Price - Unit_Cost) * quantity_sold) / 1000000.00,2),'M')  as profit
from 
	sales_data
group by
	Region
order by
	Profit desc;

--Category With Highest Profit
select
	product_Category,
	Concat(Round(SUM((Unit_Price - Unit_Cost) * quantity_sold) / 1000000.00,2),'M')  as total_profit
from
	sales_data
group by
	Product_Category
order by
	total_profit desc;

--Sales Representative with High Profit
select
	Sales_Rep,
	Concat(Round(SUM((Unit_Price - Unit_Cost) * quantity_sold) / 1000000.00,2),'M')  as total_profit
from
	sales_data
group by
	Sales_Rep
ordeR by
	total_profit desc;

--Product with Highest Profit
Select
	top 10
	Product_ID,
	Concat(Round(SUM((Unit_Price - Unit_Cost) * quantity_sold) / 10000.00,2),'M')  as total_profit
from
	sales_data
group by
	Product_ID
order by
	total_profit desc;

--
select
	Product_Category,
	ROUND(
		(sum((unit_price - unit_cost) * quantity_sold) * 100.0) /
		SUM(unit_price * quantity_sold),
		2
		) as profit_margin_percentaage
from
	sales_data
group by
	Product_Category
order by
	profit_margin_percentaage desc;


--see Complete Data
select * from sales_data