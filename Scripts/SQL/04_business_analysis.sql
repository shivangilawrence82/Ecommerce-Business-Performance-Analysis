
--1. Overall Sales Performance
SELECT
    SUM(LineValue) AS NetSales,
    SUM(Quantity) AS NetQuantity,
    COUNT(DISTINCT TransactionNo) AS TotalTransactions,
    COUNT(DISTINCT CustomerNo) AS TotalCustomers,
    SUM(LineValue) / COUNT(DISTINCT TransactionNo) AS AverageTransactionValue
FROM dbo.RetailSales;

/*
Business Insights:
1. The business generated net sales of 60.12 million
   in the dataset's recorded monetary units.

2. A total of 23,204 distinct transactions were recorded
   across 4,738 identified customers.

3. The average transaction value was 2,590.79,
   representing the average net sales per transaction.

4. The net quantity sold was 5,305,413 units after
   accounting for negative quantities.

5. These KPIs provide an overall snapshot of sales
   performance and establish a baseline for further
   product, customer, and geographic analysis.

Note: Net sales and net quantity include cancellation-related
negative values. The dataset does not specify a currency.
*/

-- 2. Monthly Sales Trends

SELECT
    YearMonth,
    SUM(LineValue) AS MonthlySales,
    SUM(Quantity) AS MonthlyQuantity,
    COUNT(DISTINCT TransactionNo) AS TotalTransactions
FROM dbo.RetailSales
GROUP BY YearMonth
ORDER BY YearMonth;

/*
Business Insight:
Monthly sales increased significantly between September and November 2019,
with November recording the highest sales of 7,712,836.31.

November also had the highest transaction count (3,146).
December 2019 is incomplete because the dataset ends on December 9,
so it should not be directly compared with full months.
*/

-- 3. Top 10 Products by Net Sales

SELECT TOP 10
    ProductNo,
    ProductName,
    SUM(LineValue) AS TotalSales,
    SUM(Quantity) AS TotalQuantity
FROM dbo.RetailSales
GROUP BY ProductNo, ProductName
ORDER BY TotalSales DESC;

/*
Business Insight:
Popcorn Holder recorded the highest net sales at 583,075.23,
followed by World War 2 Gliders Asstd Designs at 556,157.63.

Paper Craft Little Birdie ranked third in net sales but recorded
zero net quantity. This suggests that positive and negative
quantities may have offset each other and warrants further investigation.
*/

-- 4. Top 10 Customers by Net Sales

SELECT TOP 10
    CustomerNo,
    SUM(LineValue) AS TotalSales,
    COUNT(DISTINCT TransactionNo) AS TotalTransactions
FROM dbo.RetailSales
WHERE CustomerNo IS NOT NULL
GROUP BY CustomerNo
ORDER BY TotalSales DESC;

/*
Business Insight:
Customer 14646 recorded the highest net sales at 2,108,959.95
across 74 transactions.

Customer 14911 recorded the highest transaction frequency
among the top 10 customers, with 241 transactions.

This highlights the difference between customer value
and purchase frequency.
*/

-- 5. Repeat vs One-Time Customers

WITH CustomerFrequency AS (
    SELECT
        CustomerNo,
        COUNT(DISTINCT TransactionNo) AS TotalTransactions
    FROM dbo.RetailSales
    WHERE CustomerNo IS NOT NULL
    GROUP BY CustomerNo
)
SELECT
    CASE
        WHEN TotalTransactions = 1 THEN 'One-Time Customer'
        ELSE 'Repeat Customer'
    END AS CustomerType,
    COUNT(*) AS TotalCustomers
FROM CustomerFrequency
GROUP BY
    CASE
        WHEN TotalTransactions = 1 THEN 'One-Time Customer'
        ELSE 'Repeat Customer'
    END;

/*
Business Insight:
Out of 4,738 identified customers, 3,319 (70.05%) made
multiple transactions, while 1,419 (29.95%) made only
one transaction during the dataset period.

This indicates substantial repeat purchasing activity.
*/

-- 6. Country-wise Sales Performance

SELECT
    Country,
    SUM(LineValue) AS TotalSales,
    SUM(Quantity) AS TotalQuantity,
    COUNT(DISTINCT TransactionNo) AS TotalTransactions
FROM dbo.RetailSales
GROUP BY Country
ORDER BY TotalSales DESC;

/*
Business Insight:
The United Kingdom is the largest market, generating
49,837,557.96 in net sales and accounting for approximately
82.9% of overall net sales.

The Netherlands and EIRE rank second and third respectively.
Sales are heavily concentrated in the UK market.
*/

-- 7. Cancellation Analysis

SELECT
    IsCancellation,
    COUNT(*) AS TotalRecords,
    COUNT(DISTINCT TransactionNo) AS TotalTransactions,
    SUM(Quantity) AS TotalQuantity,
    SUM(LineValue) AS TotalSales
FROM dbo.RetailSales
GROUP BY IsCancellation
ORDER BY IsCancellation;

/*
Business Insight:
Cancellation-related records account for approximately 1.61%
of all records and contribute -2,664,628.15 to net sales.

These records contain negative quantities and values.
They are treated as cancellation-related activity, not
necessarily confirmed refunds or matched customer returns.
*/

-- 8. Top 10 Products by Net Quantity

SELECT TOP 10
    ProductNo,
    ProductName,
    SUM(Quantity) AS TotalQuantity,
    SUM(LineValue) AS TotalSales
FROM dbo.RetailSales
GROUP BY ProductNo, ProductName
ORDER BY TotalQuantity DESC;

/*
Business Insight:
Popcorn Holder is the top-performing product by both net
quantity sold and net sales.

Product rankings vary when comparing quantity and sales,
showing that high sales volume does not always translate
into the highest sales value.
*/

-- 9. Sales Performance by Day of the Week

SELECT
    DayOfWeek,
    SUM(LineValue) AS TotalSales,
    SUM(Quantity) AS TotalQuantity,
    COUNT(DISTINCT TransactionNo) AS TotalTransactions
FROM dbo.RetailSales
GROUP BY DayOfWeek
ORDER BY
    CASE DayOfWeek
        WHEN 'Monday' THEN 1
        WHEN 'Tuesday' THEN 2
        WHEN 'Wednesday' THEN 3
        WHEN 'Thursday' THEN 4
        WHEN 'Friday' THEN 5
        WHEN 'Saturday' THEN 6
        WHEN 'Sunday' THEN 7
    END;

    /*
Business Insight:
Sunday records the highest net sales and transaction count,
while Wednesday records the lowest among the observed days.

Friday and Saturday also contribute substantial sales.
No Tuesday records are present in the dataset, so no
conclusion can be drawn about Tuesday business activity.
*/

-- 10. Average Transaction Value by Country

SELECT
    Country,
    SUM(LineValue) AS TotalSales,
    COUNT(DISTINCT TransactionNo) AS TotalTransactions,
    SUM(LineValue) / COUNT(DISTINCT TransactionNo) AS AverageTransactionValue
FROM dbo.RetailSales
GROUP BY Country
ORDER BY AverageTransactionValue DESC;

/*
Business Insight:
The Netherlands has the highest average transaction value,
followed by Singapore and Australia.

The United Kingdom contributes the highest total sales but
has a lower average transaction value than several other
countries.

Average transaction values for countries with very few
transactions should be interpreted cautiously.
*/

-- 11. Top 10 Customers by Average Transaction Value

SELECT TOP 10
    CustomerNo,
    SUM(LineValue) AS TotalSales,
    COUNT(DISTINCT TransactionNo) AS TotalTransactions,
    SUM(LineValue) / COUNT(DISTINCT TransactionNo) AS AverageTransactionValue
FROM dbo.RetailSales
WHERE CustomerNo IS NOT NULL
GROUP BY CustomerNo
ORDER BY AverageTransactionValue DESC;

/*
Business Insight:
Customers 15941 and 14365 have the highest average
transaction values, but each has only one transaction.

Customer 12415 has a lower average transaction value
but demonstrates activity across 24 transactions.

Average transaction value should be interpreted alongside
transaction frequency to avoid overvaluing one-time purchases.
*/

-- 12. Top 10 Customers by Purchase Frequency

SELECT TOP 10
    CustomerNo,
    COUNT(DISTINCT TransactionNo) AS TotalTransactions,
    SUM(LineValue) AS TotalSales
FROM dbo.RetailSales
WHERE CustomerNo IS NOT NULL
GROUP BY CustomerNo
ORDER BY TotalTransactions DESC;

/*
Business Insight:
Customer 14911 has the highest purchase frequency with
241 distinct transactions.

Customer 14646 has fewer transactions (74) but generates
the highest net sales among the top 10 frequent customers.

This shows that purchase frequency and total customer value
are two different measures of customer performance.
*/