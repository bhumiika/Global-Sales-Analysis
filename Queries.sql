SET GLOBAL local_infile = 1;

SHOW VARIABLES LIKE 'secure_file_priv';

DROP TABLE IF EXISTS superstore;

DROP TABLE IF EXISTS superstore;

CREATE TABLE superstore (
    Category TEXT,
    `Customer ID` TEXT,
    Discount DOUBLE,
    `Order ID` TEXT,
    Profit DOUBLE,
    Quantity INT,
    Region TEXT,
    Sales DOUBLE,
    Segment TEXT,
    `Sub Category` TEXT,
    Year INT,
    `Week Number` INT,
    `Profit Margin` DOUBLE
);

SET SESSION sql_mode = '';

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/superstore.csv'
INTO TABLE superstore
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(Category, `Customer ID`, @Discount, `Order ID`, @Profit, @Quantity, Region, @Sales, Segment, `Sub Category`, Year, `Week Number`, @ProfitMargin)
SET
Discount = NULLIF(TRIM(@Discount), ''),
Profit = NULLIF(TRIM(@Profit), ''),
Quantity = NULLIF(TRIM(@Quantity), ''),
Sales = NULLIF(TRIM(@Sales), ''),
`Profit Margin` = NULLIF(TRIM(@ProfitMargin), '');

SELECT COUNT(*) FROM superstore;

#Overall Business Performance

SELECT 
    SUM(Sales) AS Total_Revenue,
    SUM(Profit) AS Total_Profit,
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM superstore;

#Profit Leakage
SELECT 
    `Sub Category`,
    SUM(Sales) AS Revenue,
    SUM(Profit) AS Profit
FROM superstore
GROUP BY `Sub Category`
HAVING SUM(Profit) < 0
ORDER BY Profit ASC;

#Top Customers
SELECT 
    `Customer ID`,
    SUM(Sales) AS Total_Spent
FROM superstore
GROUP BY `Customer ID`
ORDER BY Total_Spent DESC
LIMIT 10;

#Customer Segmentation
SELECT 
    `Customer ID`,
    SUM(Sales) AS Total_Spent,
    CASE 
        WHEN SUM(Sales) > 10000 THEN 'High Value'
        WHEN SUM(Sales) BETWEEN 5000 AND 10000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS Segment_Type
FROM superstore
GROUP BY `Customer ID`;

#Region Wise Analysis
SELECT 
    Region,
    SUM(Sales) AS Revenue,
    SUM(Profit) AS Profit
FROM superstore
GROUP BY Region;