# Customer Shopping Behaviour Analysis

An end-to-end retail analytics project using **Python (Pandas), PostgreSQL and Power BI** to explore customer purchasing patterns, revenue, product preferences, discounts, shipping choices, ratings and subscription behaviour.

## Project Overview

This project analyses customer-level shopping data to understand how different customer groups purchase, which products are popular or highly rated, how discount use varies by product, and how subscription and shipping choices relate to purchasing behaviour.

The workflow covers data inspection and preparation in Python, loading the prepared dataset into PostgreSQL, writing analytical SQL queries, and presenting selected metrics in an interactive Power BI report.

## Dataset

- **Records:** 3,900 customer records
- **Original fields:** 18
- **Missing values found:** 37 values in `Review Rating`; the other original fields were complete
- **Prepared features:** `age_group` and `purchase_frequency_days`

The source fields include customer ID, age, gender, item purchased, category, purchase amount, location, size, colour, season, review rating, subscription status, shipping type, discount and promo-code flags, previous purchases, payment method, and purchase frequency.

> The notebook expects the source CSV to be named `customer_shopping_behavior.csv`. Add the dataset to your local project folder and confirm that you have permission to redistribute it before committing it to a public repository. The CSV was not included with the project files supplied for this README.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data inspection, cleaning and feature engineering |
| Pandas | DataFrame operations, missing-value treatment, grouping and transformation |
| PostgreSQL | Storing the prepared customer table and performing SQL analysis |
| SQLAlchemy / psycopg2 | Connecting Python to PostgreSQL and loading the DataFrame |
| Power BI | Interactive dashboard and business reporting |

## Project Workflow

### 1. Data Preparation with Python

The Jupyter Notebook follows these preparation steps:

1. Loaded the customer shopping behaviour CSV into a Pandas DataFrame.
2. Inspected the dataset structure, column data types, descriptive statistics and missing values.
3. Found **37 missing values** in `review_rating`.
4. Filled missing review ratings using the **median review rating within each product category**, using `groupby()` and `transform()`.
5. Verified that the prepared DataFrame contained no remaining null values.
6. Standardised column names to lowercase snake_case and renamed `purchase_amount_(usd)` to `purchase_amount`.
7. Created `age_group` using four quantile-based groups: Young Adult, Adult, Middle Aged and Senior.
8. Converted purchase-frequency labels into approximate day values in `purchase_frequency_days`.
9. Removed the reviewed `promo_code_used` field from the prepared DataFrame.
10. Loaded the prepared data into PostgreSQL using SQLAlchemy and Pandas `to_sql()`.

### 2. PostgreSQL Database

The prepared DataFrame is loaded into the `customer` table in the `customer_shopping_db` database. The SQL analysis uses aggregations, filtering, conditional logic, common table expressions (CTEs), and window functions.

### 3. SQL Analysis

The SQL scripts cover the following business questions:

| Analysis | What it examines |
|---|---|
| Revenue by gender | Total purchase revenue grouped by gender |
| Discount and spending | Customers who used a discount and whose purchase amount was at least the overall average |
| Product ratings | Five products with the highest average review rating |
| Shipping comparison | Average purchase amounts for Standard and Express shipping |
| Subscription analysis | Customer count, average spending and total revenue for subscribers and non-subscribers |
| Discount dependency | Products with the highest percentage of purchases using a discount |
| Customer segmentation | New, Returning and Loyal customer groups based on previous purchases |
| Product popularity | Top three most-purchased items within each category, ranked using `ROW_NUMBER()` |
| Repeat buyers | Subscription status among customers with more than five previous purchases |
| Age-group revenue | Total purchase revenue across the engineered age groups |

**Customer segment rules used in this project:**

- **New:** 1 previous purchase
- **Returning:** 2–10 previous purchases
- **Loyal:** More than 10 previous purchases

### 4. Power BI Dashboard

The Power BI report is titled **Customer Shopping Behaviour Dashboard**. It contains four KPI cards:

- Total Customers
- Total Revenue
- Average Purchase Amount
- Average Review Rating

The report also includes visuals for:

- Customer distribution by subscription status
- Revenue by gender
- Revenue by product category
- Revenue by age group
- Top 10 products by revenue

Five slicers are available for subscription status, gender, category, shipping type and payment method. A Reset button clears slicer selections.

## Dashboard Screenshots

Add screenshots from the Power BI report to the `screenshots/` folder and use the suggested filenames below. The image references are placeholders until the screenshots are added to the repository.

### Dashboard Overview

![Customer Shopping Behaviour Dashboard](screenshots/customer-shopping-dashboard.png)

### KPI Cards and Customer Overview

![Dashboard KPI cards and customer overview](screenshots/dashboard-kpis-customer-overview.png)

### Product and Revenue Analysis

![Product and revenue analysis visuals](screenshots/dashboard-product-revenue-analysis.png)

### Dashboard Filters

![Dashboard slicers and filtering](screenshots/dashboard-filters.png)

## Repository Structure

A suggested GitHub repository layout:

```text
customer-shopping-behaviour-analysis/
│
├── README.md
├── notebooks/
│   └── Customer_Shopping_Behaviour.ipynb
├── sql/
│   └── customer_shopping.sql
├── dashboard/
│   └── customer_shopping_dashboard.pbix
├── screenshots/
│   ├── customer-shopping-dashboard.png
│   ├── dashboard-kpis-customer-overview.png
│   ├── dashboard-product-revenue-analysis.png
│   └── dashboard-filters.png
└── data/
    └── customer_shopping_behavior.csv   # Add locally if redistribution is permitted
```

You can adjust the filenames and folders to match the structure of your repository.

## How to Run the Project

### Prerequisites

- Python 3.x
- Jupyter Notebook
- PostgreSQL
- Power BI Desktop (to open and interact with the `.pbix` report)

### 1. Install Python dependencies

```bash
pip install pandas numpy sqlalchemy psycopg2-binary jupyter
```

### 2. Prepare the source data

Place `customer_shopping_behavior.csv` in the project directory, or update the CSV path in the notebook to match your local location.

### 3. Create the PostgreSQL database

Create a database named `customer_shopping_db` in PostgreSQL. The notebook loads the prepared DataFrame into a table named `customer`.

### 4. Configure the database connection securely

Set your PostgreSQL connection details locally, then read them from environment variables in the notebook. Do **not** commit database passwords or other credentials to GitHub.

Example connection code:

```python
import os
from sqlalchemy import URL, create_engine

connection_url = URL.create(
    drivername="postgresql+psycopg2",
    username=os.environ["PGUSER"],
    password=os.environ["PGPASSWORD"],
    host=os.getenv("PGHOST", "localhost"),
    port=int(os.getenv("PGPORT", "5432")),
    database=os.environ["PGDATABASE"]
)

engine = create_engine(connection_url)
```

Set `PGUSER`, `PGPASSWORD`, `PGHOST`, `PGPORT` and `PGDATABASE` in your local environment before running the notebook. Keep any `.env` file out of version control.

### 5. Run the notebook

Open `Customer_Shopping_Behaviour.ipynb` in Jupyter Notebook and run the cells in order. The notebook cleans and prepares the data, then loads it into the PostgreSQL `customer` table.

### 6. Run the SQL analysis

Open the SQL file in pgAdmin or another PostgreSQL client, connect to `customer_shopping_db`, and execute the analysis queries after the `customer` table has been created.

### 7. Open the Power BI report

Open the `.pbix` file in Power BI Desktop. If Power BI prompts for data-source settings or credentials, configure them for your local setup.

## Key Skills Demonstrated

- Data profiling and missing-value treatment with Pandas
- Grouping, transformation and feature engineering
- SQL aggregations, subqueries, `CASE`, CTEs and window functions
- Python-to-PostgreSQL data loading with SQLAlchemy
- KPI reporting, interactive visuals and slicers in Power BI
- Translating customer-level data into business-focused analytical questions

## Notes and Validation

- The notebook records the initial dataset profile and cleaning steps; the SQL file contains the ten analysis queries.
- The supplied project materials do not include saved result tables for each SQL query. This README therefore describes the analyses performed rather than stating unverified query outcomes.
- The project summary notes that the total-revenue display should be checked against the live Power BI measure before publishing screenshots. Confirm and standardise that figure in the report before adding screenshots.
- The notebook originally contains a database password directly in a code cell. Remove hard-coded credentials before publishing the notebook, use environment variables or a local untracked configuration file, and rotate the password if it is a real or reused credential.

## Conclusion

This project demonstrates an end-to-end customer analytics workflow: preparing retail customer data with Python, analysing it in PostgreSQL, and communicating customer, product and revenue patterns through an interactive Power BI dashboard.
