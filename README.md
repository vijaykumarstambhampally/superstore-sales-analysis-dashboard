# Retail Sales Analysis Dashboard

**An end-to-end analysis of the Superstore sales dataset using Excel, SQL (MySQL) and Power BI, answering which products, regions and customer segments drive revenue and profit, and how sales trend over time.**

![Dashboard Overview](images/excel dashboard.png, powerbi dahboard)

---

## Table of Contents

1. [Business Problem](#business-problem)
2. [Dataset](#dataset)
3. [Tools Used](#tools-used)
4. [Project Workflow](#project-workflow)
5. [Key Insights](#key-insights)
6. [Recommendations](#recommendations)
7. [Repository Structure](#repository-structure)
8. [How to Reproduce](#how-to-reproduce)
9. [Contact](#contact)

---

## Business Problem

A retail company wants to understand where its money is made and lost. This project answers four questions:

1. **Which products generate the maximum revenue?**
2. **Which region performs best?**
3. **Which customer segments are most profitable?**
4. **What are the monthly sales trends?**

---

## Dataset

- **Source:** [Sample Superstore dataset (Kaggle)](https://www.kaggle.com/) 
- **Size:** 9,994 rows and 21 columns in the raw file (9,993 rows after cleaning)
- **Period:** January 2014 to December 2017
- **Scope:** 5,009 orders, 793 customers, 3 segments, 4 regions, 3 categories (United States)

**Key columns:** Order ID, Order Date, Ship Date, Ship Mode, Customer ID, Segment, City, State, Region, Product ID, Category, Sub-Category, Product Name, Sales, Quantity, Discount, Profit.

---

## Tools Used

| Tool | Purpose |
|---|---|
| **Excel** | Data cleaning, helper columns and PivotTables for first-look analysis |
| **MySQL** (Workbench) | Data validation and business queries, including window functions |
| **Power BI** | Data model, DAX measures and the interactive dashboard |
| **Git / GitHub** | Version control and portfolio publishing |

---

## Project Workflow

### 1. Data Cleaning (Excel)

| Issue found | Fix |
|---|---|
| Two mixed date formats (`m/d/yyyy` and `mm-dd-yyyy`), both month-first | Converted to a single date type (`yyyy-mm-dd`) |
| 1 exact duplicate row (identical except Row ID) | Removed (9,994 to 9,993 rows) |
| 16 Product Names with trailing spaces | Trimmed |
| `Country` column had one value only (United States) | Dropped |
| Helper columns needed for analysis | Added Year, Month Num, Month Name, Year-Month, Ship Days and Profit Margin |

**Validation totals after cleaning:** 9,993 rows, sales **2,296,919.49**, profit **286,409.08**. These totals match across Excel, SQL and Power BI.

**Data note:** 32 Product IDs map to two different product names, so product analysis groups by **Product Name**, not Product ID.

### 2. Data Analysis (SQL)

The cleaned data was loaded into MySQL (`superstore_db`) and analysed with queries covering:

- Data quality checks (row counts, NULLs, duplicates, date logic)
- Top products by revenue, profit and quantity
- Region and state performance, with profit margin calculated as `SUM(profit) / SUM(sales)` (never an average of row-level ratios)
- Segment profitability, unique customers and average order value
- Monthly, yearly and calendar-month sales trends
- Profit by discount band, using `CASE WHEN`

### 3. Dashboard (Power BI)

- Built a `Date` table and a one-to-many relationship to `Order Date`
- Wrote DAX measures: Total Sales, Total Profit, Profit Margin %, Total Orders, Total Customers, Avg Order Value, Sales LY and Sales YoY %
- Designed an interactive dashboard with KPI cards, trend, product, region and segment visuals, and slicers for Year, Region and Segment

- 
  <img width="1198" height="673" alt="superstore" src="https://github.com/user-attachments/assets/2088dfb8-9121-4ef0-a96b-464611f2b5d1" />



---

## Key Insights

### Overall
Total sales of **$2.30M** and profit of **$286K** (a **12.5%** margin) across 2014 to 2017.

### 1. Products: revenue and profit rankings tell different stories
- The **Canon imageCLASS 2200 Advanced Copier** is the top product by both revenue ($61.6K) and profit ($25.2K).
- Some top-revenue products lose money. The **Cisco TelePresence System EX90** ranks #3 by sales ($22.6K) but has a **-$1.8K** profit.
- Top sellers by volume are cheap Office Supplies (staples, binders), which contribute little revenue.

### 2. Regions: West leads, Central lags
| Region | Sales | Profit | Margin |
|---|---|---|---|
| West | $725.5K | $108.4K | 14.9% |
| East | $678.5K | $91.5K | 13.5% |
| South | $391.7K | $46.7K | 11.9% |
| Central | $501.2K | $39.7K | **7.9%** |

Central earns more revenue than South but less profit.

### 3. States: big markets, big losses
**5 of the top 10 states by revenue are loss-making**: Texas (-$25.7K), Ohio (-$17.0K), Pennsylvania (-$15.6K), Illinois (-$12.6K) and Florida (-$3.4K). California ($76.4K profit) and New York ($74.0K) are the profit engines.

### 4. Segments: Consumer is biggest, Home Office is most efficient
| Segment | Sales | Profit | Margin | Customers |
|---|---|---|---|---|
| Consumer | $1.16M | $134.1K | 11.5% | 409 |
| Corporate | $706.1K | $92.0K | 13.0% | 236 |
| Home Office | $429.4K | $60.3K | **14.1%** | 148 |

Consumer is the most profitable in total, but Home Office has the best margin and the highest profit per customer.

### 5. Trends: strong seasonality and uneven growth
- **September to December bring in 51.6% of annual sales**; January and February together bring only 6.7%.
- Best month: **Nov 2017** ($118.4K). Worst month: **Feb 2014** ($4.5K).
- Yearly sales: 2014 $484K, 2015 $471K, 2016 $609K, 2017 $733K.
- **2017 growth was less profitable**: sales grew 20% but profit grew only 14%, and margin slipped from 13.4% to 12.7%.

### 6. Furniture is the weak category
Furniture margins are only **1.8% to 3.3%** in every segment, compared with 15% to 21% for Technology and Office Supplies. Furniture generates about $742K in sales but only about $18.5K in profit.

### 7. Discounting is the main driver of losses
| Discount band | Order lines | Sales | Profit | Margin |
|---|---|---|---|---|
| No discount | 4,798 | $1,087.9K | $321.0K | **29.5%** |
| Low (1 to 20%) | 3,803 | $846.5K | $100.8K | 11.9% |
| Medium (21 to 40%) | 459 | $233.9K | -$35.8K | -15.3% |
| High (over 40%) | 933 | $128.6K | -$99.6K | **-77.4%** |

Discounts above 20% affect only about 14% of order lines, yet lose about **$135K** combined, nearly half of the company's total profit.

---

## Recommendations

1. **Cap discounts at 20%** and require approval for anything higher. Discounts above 20% lose money in every band analysed.
2. **Review pricing and discounting in Furniture**, especially in the Consumer segment, where $391K of sales earned only $7K of profit.
3. **Investigate loss-making large states** (Texas, Ohio, Pennsylvania, Illinois) for discount levels and product mix.
4. **Plan inventory and promotions around Sep to Dec**, but set discount limits for the peak, since margins are lower in the busiest months.
5. **Improve Central region margins** (7.9%) by checking its discounting practices against the West.
6. **Review loss-making top sellers** such as the Cisco TelePresence EX90 before promoting them further.
7. **Monitor margin as sales grow**, since 2017 growth was less profitable than 2016.

---

## Repository Structure

```
superstore-sales-dashboard/
├── README.md
├── data/
│   ├── raw/                  # Original Superstore CSV
│   └── cleaned/              # Cleaned CSV used for SQL and Power BI
├── excel/                    # Cleaning workbook and PivotTables
├── sql/
│   ├── 01_create_table.sql   # Database, table and data load
│   └── 02_business_queries.sql  # Analysis queries
├── powerbi/
│   └── superstore_dashboard.pbix
├── images/                   # Dashboard screenshots
```

---

## How to Reproduce

1. **Get the data.** Download the Superstore dataset from Kaggle and place it in `data/raw/`.
2. **Clean it.** Follow the cleaning steps above in Excel (or use the cleaned file in `data/cleaned/`). Make sure dates are in `yyyy-mm-dd` format.
3. **Load into MySQL.** Run `sql/01_create_table.sql`. Update the file path in the `LOAD DATA LOCAL INFILE` statement. If you get error 2068, add `OPT_LOCAL_INFILE=1` under *Connection → Advanced → Others* in MySQL Workbench.
4. **Validate.** Run `sql/02_data_cleaning.sql`. You should see 9,993 rows, sales of 2,296,919.49 and profit of 286,409.08.
5. **Analyse.** Run `sql/03_business_queries.sql`.
6. **Open the dashboard.** Open `powerbi/superstore_dashboard.pbix` in Power BI Desktop. If prompted, point the data source to your local copy of the cleaned CSV.

**Tip:** the CSV contains product names with inch marks (for example `13-3/4"`), stored as doubled quotes. The MySQL Workbench import wizard stops at these rows, so use `LOAD DATA` with `ESCAPED BY '"'` as in the script.

---

## Contact

**[Vijay kumar stambhampally]**
- LinkedIn: [linkedin.com/in/vijay-kumar-stambhampally-23394b3a7/]
- GitHub: [github.com/vijaykumarstambhampally]
- Email: [vijaykumar.stambhampally@gmail.com]

*If you found this project useful, feel free to star the repo.*
