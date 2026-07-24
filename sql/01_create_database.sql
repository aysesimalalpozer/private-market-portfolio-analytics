IF DB_ID('PrivateMarketAnalyticsDb') IS NULL
BEGIN
    CREATE DATABASE PrivateMarketAnalyticsDb;
END;
GO

USE PrivateMarketAnalyticsDb;
GO

SELECT DB_NAME() AS CurrentDatabase;


