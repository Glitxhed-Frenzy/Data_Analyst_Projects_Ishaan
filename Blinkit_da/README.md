# BlinkIT Grocery Data Analysis

An end-to-end grocery retail analytics project using **Python (Jupyter Notebook), PostgreSQL and Power BI**. The project covers data cleaning, exploratory analysis, chart creation, SQL-based business analysis and interactive dashboard reporting using item-level sales and outlet information.

> **Project goal:** Understand how grocery sales vary by product attributes and outlet characteristics, and communicate the findings through Python visualisations, SQL analysis and a Power BI dashboard.

---

## Table of Contents

- [Project Overview](#project-overview)
- [Dataset](#dataset)
- [Tools and Technologies](#tools-and-technologies)
- [Project Workflow](#project-workflow)
- [Python Data Cleaning and Analysis](#python-data-cleaning-and-analysis)
- [Python Charts and Visualisations](#python-charts-and-visualisations)
- [PostgreSQL and SQL Analysis](#postgresql-and-sql-analysis)
- [Power BI Dashboard](#power-bi-dashboard)
- [Screenshots](#screenshots)
- [Key Dataset Metrics](#key-dataset-metrics)
- [Repository Structure](#repository-structure)
- [How to Run the Project](#how-to-run-the-project)
- [Skills Demonstrated](#skills-demonstrated)
- [Conclusion](#conclusion)

---

## Project Overview

This project analyses a BlinkIT grocery dataset containing item-level sales, product attributes and outlet information. It uses Python and PostgreSQL for data preparation and analysis, Python charts to explore and communicate patterns, and Power BI for interactive reporting.

The project addresses business questions such as:

- What are the overall sales, average sales, item count and average rating?
- How do sales differ between Low Fat and Regular products?
- Which item types contribute the most to total sales?
- How do Low Fat and Regular product sales compare across outlet location types?
- How do sales vary by outlet establishment year, outlet size and outlet location?
- How do key performance metrics differ across outlet types?

## Dataset

The source workbook contains **8,523 records and 12 columns**. Each record describes a grocery item and its associated sales, product and outlet attributes.

### Dataset fields

| Column | Description |
|---|---|
| `Item Fat Content` | Fat-content classification of the item |
| `Item Identifier` | Item identifier |
| `Item Type` | Grocery product type/category |
| `Outlet Establishment Year` | Year the outlet was established |
| `Outlet Identifier` | Outlet identifier |
| `Outlet Location Type` | Outlet location tier |
| `Outlet Size` | Outlet size classification |
| `Outlet Type` | Type of grocery outlet |
| `Item Visibility` | Item visibility measure |
| `Item Weight` | Item weight |
| `Sales` / `Total Sales` | Sales amount recorded for the item |
| `Rating` | Item rating |

### Data preparation observations

A comparison of the supplied source workbook and cleaned export shows:

- The source data contains **1,463 missing values** in `Item Weight`; the cleaned export contains no missing values in this column.
- Inconsistent `Item Fat Content` labels were standardised. The source includes values such as `LF`, `low fat` and `reg`; the cleaned data uses `Low Fat` and `Regular`.
- The cleaned export renames `Sales` to `Total Sales` and stores sales values rounded to two decimal places.
- The cleaned export retains all **8,523 rows and 12 columns**.

The project includes cleaned data exports in CSV and Excel formats. The exact missing-value imputation method should be described from the Jupyter Notebook when publishing the notebook alongside the project.

## Tools and Technologies

| Tool | Role in the project |
|---|---|
| Python | Data cleaning, preparation and exploratory analysis |
| Jupyter Notebook | Running the Python workflow and documenting analysis |
| Python charting | Creating charts to visualise grocery sales patterns during the notebook analysis |
| PostgreSQL | Loading the prepared data, standardising values and querying business metrics |
| Power BI | Building an interactive dashboard for sales and outlet analysis |
| Microsoft Excel | Reviewing and exporting the cleaned dataset |

## Project Workflow

The project follows an end-to-end analytics workflow:

1. **Data preparation in Python:** Load, inspect and clean the grocery dataset using a Jupyter Notebook.
2. **Exploratory analysis in Python:** Analyse the cleaned data and create charts to examine sales patterns across product and outlet attributes.
3. **Database analysis in PostgreSQL:** Create the `blinkit_grocery` table, load the prepared data, standardise category values and run analytical SQL queries.
4. **Dashboard reporting in Power BI:** Present KPIs and sales comparisons in an interactive report with filters and a reset control.
5. **Data export:** Export the cleaned dataset from the Jupyter Notebook to CSV and Excel files for reuse in the workflow.

## Python Data Cleaning and Analysis

Python and Jupyter Notebook were used to clean and analyse the source dataset. The cleaned CSV and Excel files were exported from the notebook workflow.

The supplied source and cleaned workbooks show these preparation outcomes:

- Missing `Item Weight` values were handled; the cleaned export contains no missing values in this field.
- Inconsistent fat-content labels were standardised to `Low Fat` and `Regular`.
- The `Sales` field was renamed to `Total Sales` in the cleaned export.
- Sales values in the cleaned export are rounded to two decimal places.
- The cleaned dataset retains 8,523 rows and 12 columns.

Python was also used for exploratory sales analysis. The notebook work included chart creation to examine and communicate patterns in the grocery data. Add the BlinkIT-specific Jupyter Notebook to the repository under `notebooks/` so visitors can review and reproduce the detailed Python steps.

## Python Charts and Visualisations

In addition to the Power BI report, charts were created in Python using Jupyter Notebook as part of the exploratory analysis. These charts provide a code-based view of the data and complement the interactive Power BI dashboard.

Add screenshots of the charts generated in the notebook below. Use the actual chart titles and filenames when you upload the images.

### Sales by Fat Content

![Sales by Fat Content](screenshots/sales_by_fat_content.png)

### Sales by Item Type

![Sales by Item Type](screenshots/sales_by_item_type.png)

### Sales by Outlet Location

![Sales by Outlet Location](screenshots/sales_by_outlet_location.png)

### Sales by Outlet Size

![Sales by Outlet Size](screenshots/sales_by_outlet_size.png)

### Sales by Outlet Year

![Sales by Outlet Year](screenshots/sales_by_outlet_year.png)


## PostgreSQL and SQL Analysis

The PostgreSQL table is named `blinkit_grocery`. The supplied table-creation script defines fields for item attributes, outlet attributes, visibility, weight, sales and rating.

### Table creation

The table is created using the supplied `insert(2).sql` script. It uses text, integer and numeric column types appropriate for the dataset fields.

### Data standardisation in SQL

The `data_cleaning.sql` script standardises the fat-content values:

```sql
UPDATE blinkit_grocery
SET item_fat_content =
    CASE
        WHEN item_fat_content IN ('LF', 'low fat') THEN 'Low Fat'
        WHEN item_fat_content = 'reg' THEN 'Regular'
        ELSE item_fat_content
    END;
```

### SQL analysis performed

The supplied KPI and analysis queries cover:

| Analysis | SQL techniques / calculations |
|---|---|
| Total Sales | `SUM(sales)` |
| Average Sales | `AVG(sales)` |
| Number of Items | `COUNT(*)` |
| Average Rating | `AVG(rating)` |
| Sales by Item Fat Content | `GROUP BY`, `SUM()` and sorting |
| Sales by Item Type | `GROUP BY`, `SUM()` and sorting |
| Fat Content Sales by Outlet Location | Conditional aggregation using `CASE` and an alternative `FILTER` approach |
| Sales by Outlet Establishment Year | `GROUP BY` and `SUM()` |
| Sales Percentage by Outlet Size | Window aggregation using `SUM(SUM(sales)) OVER()` |
| Sales by Outlet Location Type | `GROUP BY` and `SUM()` |
| Multiple Metrics by Outlet Type | `SUM()`, `AVG()` and `COUNT()` |

These queries support analysis of item performance, outlet characteristics and overall grocery sales metrics.

## Power BI Dashboard

The supplied Power BI file contains a **single-page dashboard** focused on grocery sales performance.

### KPI cards

- Total Sales
- Average Sales
- Items Count
- Average Rating

### Visual analysis

The report includes visuals for:

- Sales by Item Fat Content.
- Low Fat versus Regular sales across Outlet Location Type.
- Sales by Item Type.
- Sales by Outlet Establishment Year.
- Sales contribution by Outlet Size.
- Sales by Outlet Location Type.
- A comparison by Outlet Type showing Total Sales, Items Count, Average Sales, Average Rating and average Item Visibility.

### Filters and interactivity

The report includes slicers for outlet and item attributes, along with a metric selector used by selected visuals. A reset control clears slicer selections. Users can apply filters to explore the report from different product and outlet perspectives.

### Power BI dashboard overview

![BlinkIT Grocery Dashboard Overview](screenshots/blinkit_dash.png)


## Key Dataset Metrics

The supplied cleaned export contains the following dataset-level figures. Sales values are rounded to two decimal places in the cleaned export.

| Metric | Value from cleaned export |
|---|---:|
| Total Records / Items | 8,523 |
| Total Sales | 1,201,681.72 |
| Average Sales | 140.99 |
| Average Rating | 3.97 |

These are overall dataset metrics, not claims about a specific product or outlet ranking.

> **File format note:** The uploaded file named `BlinkIT_Grocery_Cleaned (1).xls` contains CSV-formatted text despite its `.xls` extension. Rename it with a `.csv` extension before treating it as a CSV file. The separate `.xlsx` cleaned export is an Excel workbook.

## How to Run the Project

### 1. Review the data and notebook

Open the BlinkIT-specific Jupyter Notebook and run the Python cells to review the data preparation, exploratory analysis and chart creation. The notebook exports the cleaned data to CSV and Excel formats.

### 2. Set up PostgreSQL

1. Create or select a PostgreSQL database.
2. Run the table-creation script from `insert(2).sql` (rename it to `create_table.sql` in the repository if desired).
3. Import the cleaned dataset into the `blinkit_grocery` table, matching the column order and data types.
4. Run `data_cleaning.sql` to apply the supplied fat-content standardisation query, if required for the imported data.
5. Run the queries in `KPI calculations.sql` to reproduce the SQL analysis.

### 3. Open the Power BI dashboard

Open `blinkit_dash_da.pbix` using Power BI Desktop. Use the slicers and metric selector to explore the dashboard.

## Skills Demonstrated

- Data cleaning and preparation with Python and Pandas
- Exploratory data analysis in Jupyter Notebook
- Creating charts to communicate patterns in data
- Exporting cleaned data to CSV and Excel
- PostgreSQL table creation and data standardisation
- SQL aggregation, conditional aggregation and window functions
- KPI calculation and sales analysis
- Power BI dashboard development and interactive filtering
- Communicating business information through data visualisation

## Conclusion

This project demonstrates a multi-tool analytics workflow for a grocery retail dataset. Python and Jupyter Notebook were used for data cleaning, exploratory analysis and chart creation; PostgreSQL was used to structure the data and perform business-focused SQL analysis; and Power BI was used to present key metrics and interactive comparisons. Together, these activities show how data preparation, analysis and visual reporting can support a better understanding of grocery product and outlet sales performance.
