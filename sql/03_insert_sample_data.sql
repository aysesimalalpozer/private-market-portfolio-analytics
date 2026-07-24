
---------------------------------------------------
--Adım 7 — Fon verilerini ekleme
USE PrivateMarketAnalyticsDb;
GO

INSERT INTO dbo.Funds
(
    FundName,
    Strategy,
    VintageYear,
    CommittedCapital,
    CurrencyCode,
    IsActive
)
VALUES
(
    'NorthStar Growth Fund I',
    'Growth Equity',
    2021,
    250000000.00,
    'USD',
    1
),
(
    'Anatolia Ventures Fund',
    'Venture Capital',
    2022,
    120000000.00,
    'EUR',
    1
),
(
    'Horizon Buyout Partners',
    'Buyout',
    2019,
    500000000.00,
    'USD',
    1
),
(
    'GreenFuture Infrastructure Fund',
    'Infrastructure',
    2020,
    350000000.00,
    'EUR',
    0
);
GO
-------------------------------------------------
SELECT *
FROM dbo.Funds
ORDER BY FundId;
----------------------------------------------
--Adım 8 — Şirket verilerini ekleme

INSERT INTO dbo.Companies
(
    CompanyName,
    Sector,
    Country,
    FoundedYear,
    EmployeeCount
)
VALUES
(
    'NovaPay Technologies',
    'FinTech',
    'Türkiye',
    2018,
    420
),
(
    'CloudAxis Software',
    'SaaS',
    'Germany',
    2016,
    680
),
(
    'MediCore Analytics',
    'HealthTech',
    'United Kingdom',
    2019,
    250
),
(
    'SolarGrid Energy',
    'Renewable Energy',
    'Spain',
    2015,
    1100
),
(
    'CyberShield Labs',
    'Cybersecurity',
    'Estonia',
    2017,
    310
),
(
    'UrbanCart Commerce',
    'E-Commerce',
    'Türkiye',
    2020,
    540
),
(
    'AgriSense Technologies',
    'AgriTech',
    'Netherlands',
    2018,
    190
),
(
    'LogiFlow Systems',
    'Logistics Technology',
    'Poland',
    2014,
    760
),
(
    'BioNova Therapeutics',
    'Biotechnology',
    'Switzerland',
    2013,
    280
),
(
    'QuantumWorks AI',
    'Artificial Intelligence',
    'France',
    2021,
    95
),
(
    'AquaLoop Infrastructure',
    'Water Infrastructure',
    'Portugal',
    2012,
    NULL
),
(
    'GreenMobility Networks',
    'Mobility Technology',
    'Sweden',
    2019,
    360
);
GO
------------------------------------------------
SELECT *
FROM dbo.Companies
ORDER BY CompanyId;
------------------------------------------------------
--Adım 9 — Yatırım kayıtlarını ekleme

INSERT INTO dbo.Investments
(
    FundId,
    CompanyId,
    InvestmentDate,
    InvestmentAmount,
    OwnershipPercentage,
    InvestmentStatus
)
VALUES
-- NorthStar Growth Fund I
(1, 1,  '2021-06-15', 35000000.00, 18.00, 'Active'),
(1, 2,  '2021-09-20', 28000000.00, 12.00, 'Active'),
(1, 6,  '2022-04-12', 30000000.00, 16.00, 'Active'),
(1, 5,  '2024-02-08', 20000000.00,  9.00, 'Active'),

-- Anatolia Ventures Fund
(2, 1,  '2022-03-10', 15000000.00,  7.00, 'Active'),
(2, 3,  '2022-07-18', 18000000.00, 15.00, 'Active'),
(2, 5,  '2023-01-25', 22000000.00, 14.00, 'Active'),
(2, 7,  '2023-05-16', 12000000.00, 10.00, 'Written Off'),
(2, 10, '2022-11-07', 10000000.00,  8.00, 'Active'),

-- Horizon Buyout Partners
(3, 2,  '2020-02-14', 60000000.00, 30.00, 'Active'),
(3, 8,  '2019-08-30', 55000000.00, 35.00, 'Exited'),
(3, 9,  '2020-10-05', 70000000.00, 25.00, 'Active'),

-- GreenFuture Infrastructure Fund
(4, 4,  '2020-05-22', 45000000.00, 20.00, 'Active'),
(4, 11, '2021-03-17', 40000000.00, 22.00, 'Active'),
(4, 12, '2021-12-01', 38000000.00, 18.00, 'Active');
GO
-----------------------------------------------------------
SELECT
    i.InvestmentId,
    f.FundName,
    c.CompanyName,
    i.InvestmentDate,
    i.InvestmentAmount,
    i.OwnershipPercentage,
    i.InvestmentStatus
FROM dbo.Investments AS i
INNER JOIN dbo.Funds AS f
    ON i.FundId = f.FundId
INNER JOIN dbo.Companies AS c
    ON i.CompanyId = c.CompanyId
ORDER BY i.InvestmentId;
----------------------------------------------
--Adım 10 — Değerleme verileri
INSERT INTO dbo.Valuations
(
    CompanyId,
    ValuationDate,
    EnterpriseValue,
    Revenue,
    EBITDA
)
VALUES
-- 1: NovaPay Technologies
(1, '2022-12-31', 180000000.00, 32000000.00,  4000000.00),
(1, '2023-12-31', 245000000.00, 48000000.00,  7200000.00),
(1, '2024-12-31', 330000000.00, 71000000.00, 12000000.00),

-- 2: CloudAxis Software
(2, '2022-12-31', 260000000.00, 55000000.00, 11000000.00),
(2, '2023-12-31', 310000000.00, 68000000.00, 15000000.00),
(2, '2024-12-31', 390000000.00, 85000000.00, 21000000.00),

-- 3: MediCore Analytics
(3, '2023-12-31', 120000000.00, 22000000.00,  2500000.00),
(3, '2024-12-31', 165000000.00, 34000000.00,  5200000.00),

-- 4: SolarGrid Energy
(4, '2022-12-31', 350000000.00, 90000000.00, 18000000.00),
(4, '2023-12-31', 430000000.00, 115000000.00, 25000000.00),
(4, '2024-12-31', 520000000.00, 145000000.00, 34000000.00),

-- 5: CyberShield Labs
(5, '2022-12-31', 140000000.00, 26000000.00,  3500000.00),
(5, '2023-12-31', 205000000.00, 41000000.00,  7000000.00),
(5, '2024-12-31', 290000000.00, 61000000.00, 12500000.00),

-- 6: UrbanCart Commerce
(6, '2023-12-31', 210000000.00, 98000000.00,  6500000.00),
(6, '2024-12-31', 235000000.00, 122000000.00, 8500000.00),

-- 7: AgriSense Technologies
(7, '2023-12-31', 85000000.00, 18000000.00, 1000000.00),
(7, '2024-12-31', 52000000.00, 14000000.00, -1500000.00),

-- 8: LogiFlow Systems
(8, '2022-12-31', 240000000.00, 76000000.00, 16000000.00),
(8, '2023-12-31', 275000000.00, 88000000.00, 20500000.00),

-- 9: BioNova Therapeutics
(9, '2023-12-31', 310000000.00, 42000000.00, -8000000.00),
(9, '2024-12-31', 460000000.00, 67000000.00,  3000000.00),

-- 10: QuantumWorks AI
(10, '2023-12-31', 95000000.00, NULL, -4000000.00),
(10, '2024-12-31', 175000000.00, 19000000.00, -1000000.00),

-- 11: AquaLoop Infrastructure
(11, '2023-12-31', 280000000.00, 65000000.00, 14000000.00),
(11, '2024-12-31', 325000000.00, 78000000.00, 18000000.00);
GO
-----------------------------------------------------------------
SELECT
    v.ValuationId,
    c.CompanyName,
    v.ValuationDate,
    v.EnterpriseValue,
    v.Revenue,
    v.EBITDA
FROM dbo.Valuations AS v
INNER JOIN dbo.Companies AS c
    ON v.CompanyId = c.CompanyId
ORDER BY
    c.CompanyName,
    v.ValuationDate;
-------------------------------
SELECT COUNT(*) AS ValuationCount
FROM dbo.Valuations;
-----------------------------------
