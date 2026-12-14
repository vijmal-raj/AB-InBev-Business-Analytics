# AB InBev – Global Business Performance & Financial Analytics

## Project Overview

An end-to-end data analytics project analyzing the global financial performance, regional business growth and profitability of Anheuser-Busch InBev (AB InBev).

The project uses quarterly financial data from Q1–Q3 2026 and comparative data from 2025 to transform raw financial reports into actionable business insights through Python, MySQL and interactive Power BI dashboards.

## Business Objectives

- Analyze global revenue, sales volume and profitability.
- Compare quarterly financial performance across years.
- Identify high-performing and underperforming regions.
- Evaluate organic and reported revenue growth.
- Analyze profitability margins and underlying earnings.
- Develop interactive dashboards to support business decision-making.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data extraction, cleaning and transformation |
| Pandas | Data manipulation and preprocessing |
| NumPy | Numerical operations |
| PDFPlumber | PDF data extraction |
| SQLAlchemy | Python–MySQL integration |
| MySQL | Data storage and exploratory data analysis |
| Power BI | Data modelling and dashboard development |
| DAX | Business metrics and analytical calculations |
| GitHub | Project documentation and version control |

## Data Source

The datasets were prepared using AB InBev's quarterly financial reports and Excel financial statements.

**Analysis period:** Q1–Q3 2026, with comparative data from 2025.

## Dataset Overview

| Dataset | Records |
|---|---:|
| Global Performance | 84 |
| Global Growth | 42 |
| Regional Performance | 318 |
| Regional Growth | 159 |
| Digital Commerce | 3 |
| **Total** | **606** |

## Project Workflow

Raw Financial Reports → Python Data Extraction → Data Cleaning → Data Transformation → MySQL Database → SQL Exploratory Data Analysis → Power BI Data Modelling → Interactive Dashboards → Business Insights

## 1. Data Cleaning & Transformation – Python

- Extracted financial data from Excel and PDF reports.
- Standardized column names and financial metrics.
- Restructured raw financial tables into analytical datasets.
- Handled missing values and inconsistent data formats.
- Standardized financial units and percentage values.
- Calculated reported year-over-year growth.
- Exported cleaned datasets into CSV files.
- Integrated Python with MySQL using SQLAlchemy.

## 2. Exploratory Data Analysis – MySQL

Performed SQL-based analysis to evaluate:

- Global revenue performance.
- Quarterly sales volume trends.
- Regional revenue contribution.
- Profitability and EBITDA performance.
- Organic versus reported growth.
- Regional performance rankings.
- Revenue per hectolitre.
- Digital commerce performance.

SQL concepts applied include aggregate functions, joins, common table expressions, window functions, conditional expressions and subqueries.

## 3. Power BI Dashboard

Developed three interactive report pages using DAX measures, data modelling, slicers and customized visualizations.

### Page 1 – Executive Overview

Provides a consolidated view of global business performance, including revenue, EBITDA, sales volume, profitability and regional revenue contribution.

![Executive Overview](Dashboards/Executive_Overview.png)

### Page 2 – Regional Business Performance

Analyzes geographical business performance, regional profitability, revenue contribution and growth across operating regions.

![Regional Performance](Dashboards/Regional_Performance.png)

### Page 3 – Financial & Growth Analysis

Evaluates gross profit, normalized EBIT, underlying profit, profitability margins, organic growth and earnings per share.

![Financial Growth Analysis](Dashboards/Financial_Growth_Analysis.png)

## Key Business Insights

Based on the Q1–Q3 2026 dashboard results:

- Global revenue reached approximately $48.44 billion.
- Normalized EBITDA reached approximately $17.33 billion.
- Reported revenue increased by approximately 10.68% compared with the corresponding 2025 period.
- Middle Americas generated the highest regional revenue.
- Gross profit reached approximately $27.53 billion.
- Normalized EBIT reached approximately $13.22 billion.
- Underlying profit reached approximately $6.71 billion.
- Organic revenue growth slowed from 5.8% in Q1 to 4.9% in Q3.

## Repository Structure

- **Raw Data/** – Original quarterly financial reports.
- **cleaned Data/** – Cleaned and transformed CSV datasets.
- **Python/** – Data extraction and preprocessing notebook.
- **SQL/** – SQL exploratory data analysis.
- **Power BI/** – Interactive Power BI report file.
- **Dashboards/** – Dashboard screenshots.
- **README.md** – Project documentation.

## How to View the Dashboard

1. Download the Power BI report file from the Power BI folder.
2. Open the file using Microsoft Power BI Desktop.
3. Navigate through the three report pages.
4. Use the available slicers to explore business performance.

## Project Limitations

- The analysis covers Q1–Q3 and does not represent full-year financial performance.
- Organic growth and reported growth are treated as separate financial indicators.
- Certain digital commerce figures were unavailable and retained as missing values.
- Selected digital commerce figures were manually transcribed from financial reports.
- Digital commerce data was retained for analysis but is not presented on a dedicated dashboard page.
- Dashboard calculations should be independently validated before use in financial decision-making.

## Skills Demonstrated

Python | Pandas | Data Cleaning | ETL | SQL | MySQL | Exploratory Data Analysis | Power BI | DAX | Data Modelling | Financial Analytics | Business Intelligence | Data Visualization | Business Insights

## Conclusion

This project demonstrates an end-to-end business intelligence workflow, transforming raw financial statements into structured datasets, analytical insights and interactive dashboards to support data-driven business decisions.

## Disclaimer

This is an independent educational and portfolio project based on publicly reported financial information. It is not affiliated with or endorsed by AB InBev.
