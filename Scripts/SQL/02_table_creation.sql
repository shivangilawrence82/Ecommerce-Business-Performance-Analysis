USE RetailSalesDB;
GO

CREATE TABLE RetailSales (
    TransactionNo VARCHAR(20),
    Date DATE,
    ProductNo VARCHAR(20),
    ProductName VARCHAR(255),
    Price DECIMAL(18,2),
    Quantity INT,
    CustomerNo INT NULL,
    Country VARCHAR(100),
    LineValue DECIMAL(18,2),
    Year INT,
    Month INT,
    MonthName VARCHAR(20),
    DayOfWeek VARCHAR(20),
    YearMonth VARCHAR(10),
    IsWeekend BIT,
    IsCancellation BIT
);
GO

SELECT * FROM RetailSales;

SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'RetailSales';

SELECT
    @@SERVERNAME AS ServerName,
    SYSTEM_USER AS LoginName,
    DB_NAME() AS CurrentDatabase;