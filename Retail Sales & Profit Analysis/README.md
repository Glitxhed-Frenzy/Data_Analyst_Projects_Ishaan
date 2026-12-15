# Retail Sales & Profit Analysis

An end-to-end retail data analysis project using **Microsoft Excel** and **Power BI** to clean and explore order-level sales data, identify sales and profit drivers, and present business insights through PivotTable analysis and an interactive dashboard.

---

## Project Overview

This project analyses retail order data across regions, product categories, customer segments, order priorities and time periods. The aim is to understand where sales are generated, which products and categories contribute most to revenue and profit, and how sales performance changes over time.

The supplied Excel workbook contains the original data, a cleaned dataset, PivotTable-based analysis and a written summary of findings. The Power BI report presents the key metrics and analysis in a one-page dashboard with a year slicer.

## Project Objectives

The analysis focuses on answering the following business questions:

1. Which region generates the highest sales?
2. Which product category generates the highest sales and profit?
3. Which product sub-categories contribute the most revenue?
4. Which customer segment contributes the most profit?
5. How do sales vary by order priority?
6. What is the monthly and annual sales trend?
7. What are the overall sales, profit, order and shipping-cost KPIs?

## Tools Used

| Tool | How it was used |
|---|---|
| Microsoft Excel | Reviewed the raw data, prepared the cleaned dataset, built PivotTable summaries and documented business insights. |
| Power BI Desktop | Built a one-page interactive dashboard with KPI cards, charts and a year slicer. |

> **Repository scope:** This README is based on the supplied Excel workbook and Power BI report. No Python notebook or SQL script for this specific project was included in the files reviewed, so those tools are not listed as part of the documented workflow here.

## Dataset

The workbook contains **8,399 raw records** and **8,208 records in the cleaned dataset**, with 21 columns describing orders, customers, products, sales, profit and shipping.

The main fields include:

| Field | Description |
|---|---|
| Row ID | Row-level identifier |
| Order ID | Order identifier |
| Order Date | Date the order was placed |
| Ship Date | Date the order was shipped |
| Order Priority | Priority assigned to the order |
| Order Quantity | Quantity ordered |
| Sales | Sales amount for the record |
| Discount | Discount applied |
| Ship Mode | Shipping method |
| Profit | Profit or loss for the record |
| Unit Price | Unit selling price |
| Shipping Cost | Shipping cost |
| Customer Name | Customer name |
| Province | Province or state |
| Region | Sales region |
| Customer Segment | Customer segment |
| Product Category | Broad product category |
| Product Sub-Category | Product sub-category |
| Product Name | Product description/name |
| Product Container | Product packaging/container type |
| Product Base Margin | Product base margin |

## Data Cleaning and Preparation

The workbook includes separate **Raw Data** and **Cleaned** worksheets. The documented cleaning work includes:

- Removed **191 records** where the Product Name contained only numeric values.
- Checked for exact duplicate rows; none were found in the raw data or the cleaned dataset.
- Filled **63 missing Product Base Margin values** using the average margin for the corresponding Product Sub-Category.
- Standardised the Order Date and Ship Date fields into consistent date values.
- Correctly formatted numeric fields for analysis.
- Verified that the cleaned worksheet contains 8,208 records and no remaining blank cells in the listed fields.

### Workbook Worksheets

| Worksheet | Contents |
|---|---|
| `Raw Data` | Original order-level data (8,399 records). |
| `Cleaned` | Prepared dataset used for analysis (8,208 records). |
| `Analysis` | PivotTable summaries and KPI calculations. |
| `Insights` | Written summary of the main findings. |

## Analysis Performed

The Excel Analysis worksheet contains PivotTable summaries for:

- Sales by Region
- Sales by Product Category
- Top 10 Product Sub-Categories by Sales
- Profit by Customer Segment
- Sales by Order Priority
- Monthly Sales Trend

The workbook also calculates overall business KPIs, including total sales, total profit, total orders, average discount and total shipping cost.

## Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Sales | **$14,429,983.34** |
| Total Profit | **$1,432,630.93** |
| Distinct Orders | **5,411** |
| Average Discount | **4.98%** |
| Total Shipping Cost | **$106,685.92** |

## Key Business Insights

### Regional Performance

- **West** is the highest-sales region, generating approximately **$3.51 million**.
- Ontario and the region labelled `Prarie` are the next two largest sales contributors in the workbook's regional summary.

### Product Performance

- **Technology** is the leading category by both sales and total profit.
- Technology generated approximately **$5.50 million in sales** and **$797,176.47 in profit**.
- The top three Product Sub-Categories by sales are:
  1. Office Machines — approximately **$2.17 million**.
  2. Tables — approximately **$1.90 million**.
  3. Chairs & Chairmats — approximately **$1.76 million**.

The Top 10 analysis is based on **Product Sub-Category**, rather than individual Product Name, to keep the comparison readable.

### Customer Segment Performance

- **Corporate** contributes the highest total profit among customer segments, at approximately **$568,873.06**.

### Sales Trend

- Annual sales were highest in **2009** at approximately **$4.08 million**.
- Sales declined in 2010 and 2011, followed by a partial recovery in 2012.
- The workbook's time-based analysis identifies **September 2010** as the strongest individual month and **August 2012** as the weakest.

## Power BI Dashboard

The supplied Power BI file contains a **single-page interactive report**. It includes:

### KPI Cards

- Total Sales
- Total Profit

### Charts and Visuals

- Sales by Region
- Sales by Product Category
- Top 10 Products by Sales *(using Product Sub-Category)*
- Profit by Customer Segment
- Monthly Sales Trend

### Interactive Filter

- A **Year** slicer based on the Order Date hierarchy lets users filter the dashboard by year.

### Power BI Dashboard Overview

![Retail Sales and Profit Analysis Power BI Dashboard](retail_dash.png)

## How to Explore the Project

1. Open `Project-01_Retail_Sales_Profit_Analysis.xlsx` in Microsoft Excel.
2. Review the `Raw Data` and `Cleaned` worksheets to see the source and prepared data.
3. Open the `Analysis` worksheet to explore the PivotTable summaries and KPI calculations.
4. Review the `Insights` worksheet for the written business findings.
5. Open `Retail_Sales_Analysis.pbix` in Power BI Desktop.
6. Use the Year slicer to explore how the dashboard metrics and visuals change over time.

## Skills Demonstrated

- Data cleaning and preparation
- Handling missing values and checking duplicates
- Date and numeric data preparation
- Excel PivotTables and KPI analysis
- Sales and profit analysis
- Regional, product and customer-segment analysis
- Time-based sales analysis
- Power BI dashboard development and interactive filtering
- Translating data analysis into business insights

## Data Validation Notes

- The cleaned workbook's date field header contains a trailing space (`Order Date `). The Power BI report refers to that exact field name. If you rename the column, refresh and validate the Power BI model and visuals.
- The regional summary includes a value spelled `Prarie`. Confirm whether this is the intended source label or should be standardised to `Prairie` before making further comparisons.

## Conclusion

This project demonstrates a retail analytics workflow from reviewing and preparing order-level data to analysing business performance in Excel and presenting the results in Power BI. It highlights the contribution of regions, product categories, sub-categories and customer segments, while also providing a view of sales performance over time.
