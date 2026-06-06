--Time Based Analysis

--KPI's

--
SELECT TOP 1
    YEAR(Sale_Date) AS Sales_Year,
    CONCAT(
        ROUND(SUM(Sales_Amount) / 10000.00, 2),
        'M'
    ) AS Total_Sales_Revenue
FROM sales_data
GROUP BY YEAR(Sale_Date)
ORDER BY SUM(Sales_Amount) DESC;

--
SELECT TOP 1
    YEAR(Sale_Date) AS Sales_Year,
    CONCAT('Q', DATEPART(QUARTER, Sale_Date)) AS Quarter,
    CONCAT(
        ROUND(SUM(Sales_Amount) / 10000.00, 2),
        'M'
    ) AS Total_Sales_Revenue
FROM sales_data
GROUP BY
    YEAR(Sale_Date),
    DATEPART(QUARTER, Sale_Date)
ORDER BY SUM(Sales_Amount) DESC;

--
SELECT TOP 1
    YEAR(Sale_Date) AS Sales_Year,
    DATENAME(MONTH, Sale_Date) AS Month_Name,
    CONCAT(
        ROUND(SUM(Sales_Amount) / 10000.00, 2),
        'M'
    ) AS Total_Sales_Revenue
FROM sales_data
GROUP BY
    YEAR(Sale_Date),
    MONTH(Sale_Date),
    DATENAME(MONTH, Sale_Date)
ORDER BY SUM(Sales_Amount) DESC;

--Which Year, Quarter, Month, and Day Revenue
SELECT TOP 1
    YEAR(Sale_Date) AS Sales_Year,
    CONCAT('Q', DATEPART(QUARTER, Sale_Date)) AS Quarter,
    DATENAME(MONTH, Sale_Date) AS Month_Name,
    DATENAME(WEEKDAY, Sale_Date) AS Day_Name,
    CONCAT(
        ROUND(SUM(Sales_Amount) / 10000.00, 2),
        'M'
    ) AS Total_Sales_Revenue
FROM sales_data
GROUP BY
    YEAR(Sale_Date),
    DATEPART(QUARTER, Sale_Date),
    MONTH(Sale_Date),
    DATENAME(MONTH, Sale_Date),
    DATENAME(WEEKDAY, Sale_Date)
ORDER BY SUM(Sales_Amount) DESC;

--Year & Quarter-wise Revenue & Profit
SELECT
    YEAR(Sale_Date) AS Sales_Year,
    CONCAT('Q', DATEPART(QUARTER, Sale_Date)) AS Quarter,
    CONCAT(ROUND(SUM(Sales_Amount) / 10000.00, 2), 'M') AS Total_Sales_Revenue,
    CONCAT(ROUND(SUM((Unit_Price - Unit_Cost) * Quantity_Sold) / 10000.00, 2), 'M') AS Total_Profit
FROM sales_data
GROUP BY
    YEAR(Sale_Date),
    DATEPART(QUARTER, Sale_Date)
ORDER BY
    YEAR(Sale_Date),
    DATEPART(QUARTER, Sale_Date);

--Year & Month-wise Revenue & Profit
SELECT
    YEAR(Sale_Date) AS Sales_Year,
    DATENAME(MONTH, Sale_Date) AS Month_Name,
    CONCAT(ROUND(SUM(Sales_Amount) / 10000.00, 2), 'M') AS Total_Sales_Revenue,
    CONCAT(ROUND(SUM((Unit_Price - Unit_Cost) * Quantity_Sold) / 10000.00, 2), 'M') AS Total_Profit
FROM sales_data
GROUP BY
    YEAR(Sale_Date),
    MONTH(Sale_Date),
    DATENAME(MONTH, Sale_Date)
ORDER BY
    YEAR(Sale_Date),
    MONTH(Sale_Date);

--Year & Day-wise Revenue & Profit
SELECT
    YEAR(Sale_Date) AS Sales_Year,
    DATENAME(WEEKDAY, Sale_Date) AS Day_Name,
    CONCAT(ROUND(SUM(Sales_Amount) / 10000.00, 2), 'M') AS Total_Sales_Revenue,
    CONCAT(ROUND(SUM((Unit_Price - Unit_Cost) * Quantity_Sold) / 10000.00, 2), 'M') AS Total_Profit
FROM sales_data
GROUP BY
    YEAR(Sale_Date),
    DATENAME(WEEKDAY, Sale_Date)
ORDER BY
    Sales_Year,
    CASE DATENAME(WEEKDAY, Sale_Date)
        WHEN 'Monday' THEN 1
        WHEN 'Tuesday' THEN 2
        WHEN 'Wednesday' THEN 3
        WHEN 'Thursday' THEN 4
        WHEN 'Friday' THEN 5
        WHEN 'Saturday' THEN 6
        WHEN 'Sunday' THEN 7
    END;