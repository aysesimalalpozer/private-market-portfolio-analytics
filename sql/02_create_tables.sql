USE PrivateMarketAnalyticsDb;
GO

IF OBJECT_ID('dbo.Funds', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Funds
    (
        FundId INT IDENTITY(1,1) PRIMARY KEY,

        FundName NVARCHAR(100) NOT NULL UNIQUE,

        Strategy NVARCHAR(50) NOT NULL,

        VintageYear SMALLINT NOT NULL,

        CommittedCapital DECIMAL(18,2) NOT NULL,

        CurrencyCode CHAR(3) NOT NULL
            CONSTRAINT DF_Funds_CurrencyCode DEFAULT 'USD',

        IsActive BIT NOT NULL
            CONSTRAINT DF_Funds_IsActive DEFAULT 1,

        CreatedAt DATETIME2 NOT NULL
            CONSTRAINT DF_Funds_CreatedAt DEFAULT SYSDATETIME(),

        CONSTRAINT CK_Funds_VintageYear
            CHECK (VintageYear BETWEEN 1990 AND 2100),

        CONSTRAINT CK_Funds_CommittedCapital
            CHECK (CommittedCapital > 0)
    );
END;
GO

------------------------------------------------------

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_NAME = 'Funds';



-----------------------------------------------------

  IF OBJECT_ID('dbo.Companies', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Companies
    (
        CompanyId INT IDENTITY(1,1) PRIMARY KEY,

        CompanyName NVARCHAR(150) NOT NULL UNIQUE,

        Sector NVARCHAR(100) NOT NULL,

        Country NVARCHAR(100) NOT NULL,

        FoundedYear SMALLINT NOT NULL,

        EmployeeCount INT NULL,

        CreatedAt DATETIME2 NOT NULL
            CONSTRAINT DF_Companies_CreatedAt
            DEFAULT SYSDATETIME(),

        CONSTRAINT CK_Companies_FoundedYear
            CHECK (FoundedYear BETWEEN 1800 AND 2100),

        CONSTRAINT CK_Companies_EmployeeCount
            CHECK (EmployeeCount IS NULL OR EmployeeCount > 0)
    );
END;
GO


SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_NAME = 'Companies';
-----------------------------------------------------------------

  IF OBJECT_ID('dbo.Investments', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Investments
    (
        InvestmentId INT IDENTITY(1,1) PRIMARY KEY,

        FundId INT NOT NULL,

        CompanyId INT NOT NULL,

        InvestmentDate DATE NOT NULL,

        InvestmentAmount DECIMAL(18,2) NOT NULL,

        OwnershipPercentage DECIMAL(5,2) NOT NULL,

        InvestmentStatus NVARCHAR(20) NOT NULL
            CONSTRAINT DF_Investments_Status
            DEFAULT 'Active',

        CreatedAt DATETIME2 NOT NULL
            CONSTRAINT DF_Investments_CreatedAt
            DEFAULT SYSDATETIME(),

        CONSTRAINT FK_Investments_Funds
            FOREIGN KEY (FundId)
            REFERENCES dbo.Funds(FundId),

        CONSTRAINT FK_Investments_Companies
            FOREIGN KEY (CompanyId)
            REFERENCES dbo.Companies(CompanyId),

        CONSTRAINT CK_Investments_Amount
            CHECK (InvestmentAmount > 0),

        CONSTRAINT CK_Investments_Ownership
            CHECK (
                OwnershipPercentage > 0
                AND OwnershipPercentage <= 100
            ),

        CONSTRAINT CK_Investments_Status
            CHECK (
                InvestmentStatus IN
                ('Active', 'Exited', 'Written Off')
            )
    );
END;
GO
---------------------------------------
SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_NAME = 'Investments';
  -----------------------------------------
  IF OBJECT_ID('dbo.Valuations', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Valuations
    (
        ValuationId INT IDENTITY(1,1) PRIMARY KEY,

        CompanyId INT NOT NULL,

        ValuationDate DATE NOT NULL,

        EnterpriseValue DECIMAL(18,2) NOT NULL,

        Revenue DECIMAL(18,2) NULL,

        EBITDA DECIMAL(18,2) NULL,

        CreatedAt DATETIME2 NOT NULL
            CONSTRAINT DF_Valuations_CreatedAt
            DEFAULT SYSDATETIME(),

        CONSTRAINT FK_Valuations_Companies
            FOREIGN KEY (CompanyId)
            REFERENCES dbo.Companies(CompanyId),

        CONSTRAINT CK_Valuations_EnterpriseValue
            CHECK (EnterpriseValue > 0),

        CONSTRAINT CK_Valuations_Revenue
            CHECK (Revenue IS NULL OR Revenue >= 0),

        CONSTRAINT UQ_Valuations_CompanyDate
            UNIQUE (CompanyId, ValuationDate)
    );
END;
GO
-------------------------------------------------------

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_NAME = 'Valuations';
  ----------------------------------------------
  -- ADIM 6
  SELECT
    fk.name AS ForeignKeyName,
    OBJECT_NAME(fk.parent_object_id) AS ChildTable,
    COL_NAME(
        fkc.parent_object_id,
        fkc.parent_column_id
    ) AS ChildColumn,
    OBJECT_NAME(fk.referenced_object_id) AS ParentTable,
    COL_NAME(
        fkc.referenced_object_id,
        fkc.referenced_column_id
    ) AS ParentColumn
FROM sys.foreign_keys AS fk
INNER JOIN sys.foreign_key_columns AS fkc
    ON fk.object_id = fkc.constraint_object_id
ORDER BY ChildTable, ForeignKeyName;