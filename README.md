# Investment Portfolio & Company Performance Analytics Using SQL

## Project Overview

This project demonstrates an end-to-end SQL analysis of a synthetic private markets investment portfolio.

The database contains information about investment funds, portfolio companies, investment transactions, and historical company valuations.

The project was designed to practice relational database design, data analysis, data quality checks, advanced SQL techniques, and analytical feature engineering.

> All funds, companies, transactions, valuations, and financial values used in this project are synthetic and were created for educational purposes.

---

## Business Questions

The analysis aims to answer questions such as:

- How much capital has each fund invested?
- What percentage of committed capital has been deployed?
- Which sectors and countries received the highest investment amounts?
- Which portfolio companies experienced the highest valuation growth?
- What are the latest valuations of the portfolio companies?
- Which investments have the highest estimated return multiples?
- Which companies have missing or incomplete financial information?
- How can raw investment data be transformed into an analytics-ready feature mart?

---

## Database Structure

The project contains four main tables.

### Funds

Stores information about investment funds, including:

- Fund name
- Investment strategy
- Vintage year
- Committed capital
- Currency
- Activity status

### Companies

Stores portfolio company information, including:

- Company name
- Sector
- Country
- Founding year
- Employee count

### Investments

Connects funds and companies and stores:

- Investment date
- Investment amount
- Ownership percentage
- Investment status

### Valuations

Stores historical financial information for portfolio companies:

- Valuation date
- Enterprise value
- Revenue
- EBITDA

---

## Entity Relationships

- One fund can have multiple investments.
- One company can receive investments from multiple funds.
- One company can have multiple historical valuation records.
- The `Investments` table connects the `Funds` and `Companies` tables.
- The `Valuations` table contains historical company-level financial records.

---

## SQL Techniques Used

- Database and table creation
- Primary keys and foreign keys
- `CHECK`, `DEFAULT`, and `UNIQUE` constraints
- `INNER JOIN` and `LEFT JOIN`
- Aggregate functions
- `GROUP BY` and `HAVING`
- `CASE` statements
- Common Table Expressions
- `ROW_NUMBER`
- `RANK`
- `LAG`
- Window functions
- Views
- Data quality checks
- Feature engineering
- Missing-value flags
- Financial ratio calculations

---

## Project Structure

```text
private-market-portfolio-analytics/
│
├── README.md
│
├── docs/
│   └── ai_assisted_workflow.md
│
├── images/
│   ├── 01_fund_performance_summary.png
│   ├── 02_company_performance_moic.png
│   └── 03_data_quality_summary.png
│
└── sql/
    ├── 01_create_database.sql
    ├── 02_create_tables.sql
    ├── 03_insert_sample_data.sql
    ├── 04_basic_analysis.sql
    ├── 05_advanced_analysis.sql
    ├── 06_data_quality_checks.sql
    └── 07_feature_mart.sql
```

---

## SQL File Descriptions

| File | Description |
|---|---|
| `01_create_database.sql` | Creates the SQL Server database |
| `02_create_tables.sql` | Creates tables, constraints, and relationships |
| `03_insert_sample_data.sql` | Inserts synthetic portfolio data |
| `04_basic_analysis.sql` | Performs fund, sector, country, and investment analysis |
| `05_advanced_analysis.sql` | Uses CTEs and window functions for valuation and performance analysis |
| `06_data_quality_checks.sql` | Identifies missing, incomplete, and duplicate data |
| `07_feature_mart.sql` | Creates an analytics-ready company feature view |

---

## Key Findings

- The portfolio contains **4 funds**, **12 companies**, and **15 investments**.
- Total invested capital is approximately **498 million**.
- Horizon Buyout Partners has the highest total invested amount at approximately **185 million**.
- Anatolia Ventures Fund has the highest capital deployment rate at approximately **64.17%**.
- SolarGrid Energy has an estimated MOIC of approximately **2.31x**.
- QuantumWorks AI recorded valuation growth of approximately **84.21%**.
- AgriSense Technologies experienced a valuation decline of approximately **38.82%**.
- GreenMobility Networks does not have a valuation record.
- Missing financial and company information was deliberately included to demonstrate data quality checks.

> Estimated MOIC calculations are simplified educational estimates based on ownership percentage and the latest enterprise value. They do not represent realized investment returns.

---

## Company Feature Mart

The project creates the following analytical SQL view:

```sql
dbo.vw_CompanyFeatureMart
```

The view includes features such as:

- Company age
- Number of investments
- Total investment amount
- Average investment amount
- First investment date
- Years since first investment
- Total ownership percentage
- Latest enterprise value
- Previous enterprise value
- Valuation growth rate
- Latest revenue
- Latest EBITDA
- Revenue multiple
- EBITDA multiple
- Estimated holding value
- Estimated MOIC
- Missing employee-count flag
- Missing valuation flag

This view can be used as a source for reporting, dashboard development, portfolio monitoring, or future machine-learning studies.

---

## Project Screenshots

### Fund Performance Summary

This analysis compares committed capital, investment count, total invested capital, and deployment rate across funds.

![Fund Performance Summary](images/01_fund_performance_summary.png)

### Company Performance and Estimated MOIC

This analysis uses the company feature mart to compare portfolio companies based on investment amounts, latest valuations, estimated holding values, and estimated MOIC.

![Company Performance and Estimated MOIC](images/02_company_performance_moic.png)

### Data Quality Summary

This analysis identifies missing employee information, incomplete financial records, invested companies without valuations, and duplicate valuation records.

![Data Quality Summary](images/03_data_quality_summary.png)

---

## Data Quality Scenarios

The synthetic dataset deliberately contains several data-quality situations:

- One company with a missing employee count
- One valuation record with missing revenue
- One invested company without a valuation record
- Positive and negative EBITDA values
- A written-off investment
- An exited investment
- Multiple historical valuations for the same company

These scenarios were included to demonstrate practical SQL data-quality checks and missing-value handling.

---

## How to Run the Project

Run the SQL files in the following order:

```text
1. 01_create_database.sql
2. 02_create_tables.sql
3. 03_insert_sample_data.sql
4. 04_basic_analysis.sql
5. 05_advanced_analysis.sql
6. 06_data_quality_checks.sql
7. 07_feature_mart.sql
```

The project was developed and tested using:

- Microsoft SQL Server
- SQL Server Management Studio

---

## AI-Assisted Workflow

ChatGPT was used as an educational and development assistant during project planning, SQL development, debugging, documentation, and repository organization.

All SQL scripts were reviewed, executed, tested, and validated by the project owner.

More information is available in:

[`docs/ai_assisted_workflow.md`](docs/ai_assisted_workflow.md)

---

## Data Disclaimer

All data used in this repository is fictional and synthetically generated.

The project does not contain confidential, proprietary, customer, employer, or real investment data.

---

## Author

Industrial Engineering graduate developing skills in:

- Data analytics
- SQL
- Python
- Data science
- Business analytics
- Investment and portfolio analytics