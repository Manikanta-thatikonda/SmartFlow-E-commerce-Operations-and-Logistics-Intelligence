# SmartFlow – E-commerce Operations & Logistics Intelligence

## DataSets link: https://www.kaggle.com/datasets/shashwatwork/dataco-smart-supply-chain-for-big-data-analysis

## Project pitch video(YouTube): https://youtu.be/7tin8QY9JIQ

## About the Project

SmartFlow is an end-to-end data analytics project focused on understanding e-commerce sales, delivery performance, shipping operations and product profitability.

In an e-commerce business, receiving an order is only one part of the process. Delivering products on time, managing shipping costs, understanding regional sales and maintaining profitability are equally important.

In this project, I worked with real-world supply chain data and used Excel, Python, MySQL and Power BI to convert raw data into meaningful business insights.

The main objective was to identify delivery delays, compare shipping performance, understand regional and product sales, and find transactions that were generating negative profits. The project also provides interactive dashboards to help business teams understand these results and make better decisions.

## Dataset

The project uses three datasets from the DataCo SMART Supply Chain dataset.

- **Main Dataset:** 180,519 transaction records with 53 columns containing order, customer, product, sales, shipping and delivery information.
- **Access Logs Dataset:** 469,977 records containing product access activity, dates, hours, categories and departments.
- **Data Dictionary:** 52 records containing descriptions of the main dataset columns.

The cleaned main analytical dataset contains 180,519 records and 45 columns, while the cleaned access-log dataset contains 466,728 records and 7 columns.

## Analysis

I followed an end-to-end data analytics process using four major technologies.

**1. Excel & Power Query**

I used Excel for initial data inspection and data-quality checking. I reviewed column names, missing values, duplicate records and data types before starting the analysis.

**2. Python**

I used Pandas and NumPy for data cleaning, data preparation and calculations. I also used Matplotlib and Seaborn to perform Exploratory Data Analysis (EDA) and understand sales, profit, discounts, delivery status, shipping methods, regional performance and product categories through visualizations.

**3. MySQL**

I created a database named `SmartFlow_DB` and imported the cleaned datasets into MySQL. I wrote SQL queries to analyse total sales, delivery status, shipping methods, regional performance, product categories and profitability.

I also used DISTINCT Order IDs to calculate the actual number of orders because a single order can contain multiple product items.

**4. Power BI**

I developed an interactive Power BI dashboard with four report pages:

- **Executive Overview:** Displays total sales, total profit, total orders, late delivery percentage, monthly sales trends and product-category performance.
- **Logistics & Operations:** Analyses delivery delays, shipping methods, average shipping days and regional delivery performance.
- **Business Insights:** Highlights important findings related to sales, delivery performance, shipping methods, discounts and profitability.
- **Customer & Order Insights:** Explores customer segments, order status, customer activity and sales across different cities.

I also added KPI cards, charts and interactive slicers to make the dashboard easier to explore.

## Key Insights & Outcomes

After analysing the data, I identified the following business insights:

- **Delivery Delays:** Out of 180,519 transaction records, 98,977 were marked as late deliveries, representing approximately 54.83%.
- **Shipping Performance:** First Class had the highest late-delivery rate of 95.32%, followed by Second Class at 76.63%.
- **Shipping Methods:** Standard Class was the most frequently used shipping method, accounting for 59.69% of transaction records.
- **Regional Sales:** Western Europe generated the highest regional sales of approximately 5.89 million.
- **Product Performance:** Fishing was the highest sales-generating product category, with approximately 6.93 million in sales.
- **Profitability:** 33,784 transaction records, around 18.72%, had negative item-level profit.
- **Discount Analysis:** The relationship between discount rate and item-level profit showed a very weak negative correlation of approximately -0.0186.
- **Customer Segments:** Consumer customers contributed the highest sales among the three customer segments.

These findings highlight areas that businesses can investigate further, especially delivery performance, shipping operations and product profitability.

## Challenges Faced

During this project, I faced several practical challenges:

- **Date Formatting:** Converting order date and shipping date columns into the correct date format.
- **Large Dataset Import:** Importing large datasets into MySQL. I checked the import settings, enabled the required local file loading option and used an alternative import approach.
- **Repeated Order IDs:** Initially, repeated Order IDs looked like duplicate records. Later, I understood that one order can contain multiple product items. I used distinct Order IDs to calculate the actual number of orders.
- **Data Cleaning:** Identifying missing values, duplicate records, unnecessary columns and incorrect data types.
- **Cross-Tool Validation:** Comparing important results from Python, MySQL and Power BI to check consistency.

These challenges helped me understand how real-world data analytics projects involve more than just writing queries or creating charts.

## Skills Used

Excel, Power Query, Python, Pandas, NumPy, Matplotlib, Seaborn, MySQL, SQL Queries, Data Cleaning, Data Preprocessing, Exploratory Data Analysis (EDA), Data Validation, Business Analysis, KPI Development, DAX, Data Modelling and Data Visualization.

## Outcome

This project gave me practical experience in working with a large real-world e-commerce supply chain dataset and completing an end-to-end data analytics workflow.

I learned how to inspect and clean raw data, perform analysis using Python, write SQL queries in MySQL, validate results across different tools and build interactive dashboards in Power BI.

Most importantly, I understood how data analytics can help businesses identify operational problems, monitor delivery performance, understand sales trends and investigate profitability issues.

Overall, SmartFlow helped me improve my technical skills and understand how data can support real-world business decisions.

**Tools:** Microsoft Excel | Power Query | Python | MySQL | Power BI | Jupyter Notebook

## Project Structure

- `Raw_datasets/` – Original datasets.
- `Cleaned_datasets/` – Prepared datasets used for analysis.
- `Excel_Analysis/` – Initial data inspection and data-quality checks.
- `Python_Analysis/` – Python data cleaning and EDA notebooks.
- `SQL_Analysis/` – MySQL queries used for business analysis.
- `PowerBI_Dashboard/` – Interactive Power BI dashboard file.
- `Dashboard Screenshots/` – Dashboard preview images and PDF.
- `Presentation/` – Final project presentation.
- `Project_report/` – Detailed project report.
- `Proposal/` – Initial capstone project proposal.

