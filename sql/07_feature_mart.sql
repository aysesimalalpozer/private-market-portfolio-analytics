USE PrivateMarketAnalyticsDb;
GO
-- Şirket bazlı analitik ve modelleme özellikleri

CREATE OR ALTER VIEW dbo.vw_CompanyFeatureMart
AS

WITH InvestmentSummary AS
(
    SELECT
        CompanyId,
        COUNT(InvestmentId) AS InvestmentCount,
        SUM(InvestmentAmount) AS TotalInvestedAmount,
        AVG(InvestmentAmount) AS AverageInvestmentAmount,
        MIN(InvestmentDate) AS FirstInvestmentDate,
        SUM(OwnershipPercentage) AS TotalOwnershipPercentage
    FROM dbo.Investments
    GROUP BY CompanyId
),

ValuationHistory AS
(
    SELECT
        CompanyId,
        ValuationDate,
        EnterpriseValue,
        Revenue,
        EBITDA,

        LAG(EnterpriseValue) OVER
        (
            PARTITION BY CompanyId
            ORDER BY ValuationDate
        ) AS PreviousEnterpriseValue,

        ROW_NUMBER() OVER
        (
            PARTITION BY CompanyId
            ORDER BY ValuationDate DESC
        ) AS ValuationRank

    FROM dbo.Valuations
)

SELECT
    c.CompanyId,
    c.CompanyName,
    c.Sector,
    c.Country,
    c.FoundedYear,

    YEAR(GETDATE()) - c.FoundedYear
        AS CompanyAge,

    c.EmployeeCount,

    COALESCE(i.InvestmentCount, 0)
        AS InvestmentCount,

    COALESCE(i.TotalInvestedAmount, 0)
        AS TotalInvestedAmount,

    CAST(
        COALESCE(i.AverageInvestmentAmount, 0)
        AS DECIMAL(18,2)
    ) AS AverageInvestmentAmount,

    i.FirstInvestmentDate,

    DATEDIFF(
        YEAR,
        i.FirstInvestmentDate,
        GETDATE()
    ) AS YearsSinceFirstInvestment,

    i.TotalOwnershipPercentage,

    v.ValuationDate
        AS LatestValuationDate,

    v.EnterpriseValue
        AS LatestEnterpriseValue,

    v.PreviousEnterpriseValue,

    CAST(
        100.0 *
        (
            v.EnterpriseValue
            - v.PreviousEnterpriseValue
        )
        / NULLIF(v.PreviousEnterpriseValue, 0)
        AS DECIMAL(10,2)
    ) AS ValuationGrowthRate,

    v.Revenue
        AS LatestRevenue,

    v.EBITDA
        AS LatestEBITDA,

    CAST(
        v.EnterpriseValue
        / NULLIF(v.Revenue, 0)
        AS DECIMAL(10,2)
    ) AS RevenueMultiple,

    CAST(
        v.EnterpriseValue
        / NULLIF(v.EBITDA, 0)
        AS DECIMAL(10,2)
    ) AS EBITDAMultiple,

    CAST(
        v.EnterpriseValue
        * i.TotalOwnershipPercentage / 100.0
        AS DECIMAL(18,2)
    ) AS EstimatedHoldingValue,

    CAST(
        (
            v.EnterpriseValue
            * i.TotalOwnershipPercentage / 100.0
        )
        / NULLIF(i.TotalInvestedAmount, 0)
        AS DECIMAL(10,2)
    ) AS EstimatedMOIC,

    CASE
        WHEN c.EmployeeCount IS NULL THEN 1
        ELSE 0
    END AS MissingEmployeeCountFlag,

    CASE
        WHEN v.EnterpriseValue IS NULL THEN 1
        ELSE 0
    END AS MissingValuationFlag

FROM dbo.Companies AS c

LEFT JOIN InvestmentSummary AS i
    ON c.CompanyId = i.CompanyId

LEFT JOIN ValuationHistory AS v
    ON c.CompanyId = v.CompanyId
   AND v.ValuationRank = 1;
GO

SELECT *
FROM dbo.vw_CompanyFeatureMart
ORDER BY EstimatedMOIC DESC;


-- Feature mart doğrulama sorgusu

SELECT
    CompanyName,
    Sector,
    InvestmentCount,
    TotalInvestedAmount,
    LatestEnterpriseValue,
    ValuationGrowthRate,
    EstimatedMOIC,
    MissingEmployeeCountFlag,
    MissingValuationFlag
FROM dbo.vw_CompanyFeatureMart
ORDER BY EstimatedMOIC DESC;