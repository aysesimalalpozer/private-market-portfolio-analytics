-- Analiz 9 — Her şirketin en güncel değerlemesi

WITH RankedValuations AS
(
    SELECT
        c.CompanyName,
        c.Sector,
        v.ValuationDate,
        v.EnterpriseValue,
        v.Revenue,
        v.EBITDA,

        ROW_NUMBER() OVER
        (
            PARTITION BY v.CompanyId
            ORDER BY v.ValuationDate DESC
        ) AS ValuationRank

    FROM dbo.Valuations AS v
    INNER JOIN dbo.Companies AS c
        ON v.CompanyId = c.CompanyId
)

SELECT
    CompanyName,
    Sector,
    ValuationDate,
    EnterpriseValue,
    Revenue,
    EBITDA
FROM RankedValuations
WHERE ValuationRank = 1
ORDER BY EnterpriseValue DESC;
-----------------------------------------------
