USE RetailSalesDB;
GO

BULK INSERT dbo.RetailSales
FROM 'C:\Users\shiva\retail_sales_analysis\cleaned_sales1.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    CODEPAGE = '65001',
    TABLOCK
);
GO

SELECT
    COUNT(*) AS TotalRows,
    COUNT(DISTINCT TransactionNo) AS TotalTransactions,
    COUNT(DISTINCT CustomerNo) AS TotalCustomers,
    MIN(Date) AS FirstTransactionDate,
    MAX(Date) AS LastTransactionDate
FROM dbo.RetailSales;

SELECT
    COUNT(*) AS TotalRows,
    COUNT(DISTINCT TransactionNo) AS DistinctTransactions,
    COUNT(DISTINCT CustomerNo) AS DistinctCustomers
FROM RetailSales;