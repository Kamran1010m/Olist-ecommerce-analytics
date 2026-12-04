
# Brazilian E-Commerce Analytics | Olist

An end-to-end data analytics project focused on understanding e-commerce performance, customer behavior, sales trends, and logistics efficiency using the Brazilian Olist dataset.

## Project Overview

This project analyzes real-world e-commerce data from Olist, a Brazilian online marketplace, to identify business trends, operational inefficiencies, and opportunities for revenue growth.

The objective is to transform raw transactional data into actionable business insights through SQL analysis, Python and interactive Power BI dashboards.

## Business Objectives

- Evaluate overall sales and revenue performance.
- Analyze customer purchasing behavior and retention.
- Identify top-performing product categories and sellers.
- Measure delivery performance and logistics efficiency.
- Analyze payment methods and installment behavior.
- Evaluate customer satisfaction through review scores.
- Identify business opportunities using data-driven insights.

## Dataset

**Source:** Brazilian E-Commerce Public Dataset by Olist

The dataset contains multiple interconnected tables covering:

- Customers
- Orders
- Order Items
- Products
- Sellers
- Payments
- Reviews
- Geolocation
- Product Category Translation

## Key Business Questions

1. What are the main revenue and sales trends?
2. Which product categories generate the highest revenue?
3. Which states and regions contribute most to sales?
4. What is the average order value (AOV)?
5. How does delivery performance affect customer satisfaction?
6. Which sellers demonstrate the strongest performance?
7. What are the main factors associated with poor customer reviews?
8. What opportunities exist to improve business performance?

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning, EDA and analysis |
| Pandas & NumPy | Data manipulation |
| Matplotlib & Seaborn | Data visualization |
| SQL (PostgreSQL, DBeaver) | Data modelling, querying and analysis |
| Power BI | Interactive business dashboards |
| Excel | Supporting analysis and validation |

## Project Workflow

1. Data Acquisition
2. Data Understanding
3. Data Cleaning & Preparation
4. Exploratory Data Analysis (EDA)
5. SQL-Based Business Analysis
6. KPI Development
7. Data Visualization
8. Business Insights & Recommendations

## Key Performance Indicators (KPIs)

- Total Revenue
- Total Orders
- Average Order Value (AOV)
- Average Delivery Time
- On-Time Delivery Rate
- Customer Satisfaction Score
- Cancellation Rate
- Revenue by Product Category
- Seller Performance

## Repository Structure

```text
olist-ecommerce-analytics/
│
├── sql/
│   ├── 01_schema.sql      # table definitions (9 tables)
│   ├── 02_revenue.sql     # revenue, orders, AOV, monthly trend
│   ├── 03_categories.sql  # top categories, seller revenue concentration
│   └── 04_delivery.sql    # delivery performance vs. review score
│
├── notebooks/             # Python cleaning, EDA, RFM (in progress)
├── dashboard/             # Power BI .pbix (in progress)
├── images/                # dashboard screenshots
│
└── README.md
```

Raw CSV files are not stored in this repository. Download them from Kaggle: "Brazilian E-Commerce Public Dataset by Olist".

## Key Findings (so far)

All monetary values are in Brazilian reais (R$). Revenue = sum of product prices (freight excluded), delivered orders only.

1. **Overall:** 96,478 orders were delivered (≈97% of all 99,441 orders), generating **R$13.2M** in product revenue with an average order value (AOV) of **R$137**.
2. **Strong growth:** revenue for January–August 2018 was **R$7.22M**, about **2.4×** the same period of 2017 (R$2.99M, +141%).
3. **Peak month:** November 2017 (Black Friday) reached **7,289 orders and R$988K** in revenue, +52% vs. October, followed by a 26.5% drop in December.
4. **Plateau in 2018:** monthly revenue stayed between roughly R$0.83M and R$0.98M, with most month-over-month changes within ±15%.
5. **Growth driven by volume, not basket size:** AOV stayed stable at about R$124–152 per month, so revenue growth came from more orders rather than higher spend per order.

6. **Top categories:** the 5 largest categories (health & beauty, watches & gifts, bed/bath/table, sports & leisure, computer accessories) generate **≈40%** of revenue; the top 10 generate **≈62%**.
7. **Volume vs. value:** *bed_bath_table* has the most orders (9,272) but ranks 3rd in revenue, while *watches_gifts* ranks 2nd with far fewer orders (5,495), because its revenue per order is much higher (≈R$212 vs. ≈R$110).
8. **Strong seller concentration (Pareto):** the top 10% of sellers (297 of 2,970 sellers with delivered sales) generate **67%** of revenue, and the top 20% generate **82%**. The bottom half of sellers together account for only **≈3%**.

9. **Delivery performance:** average delivery time is **12.6 days** and **93%** of orders arrive on or before the estimated date; late orders arrive **10.6 days** late on average.
10. **Late delivery destroys satisfaction:** the average review score falls from **4.29** for on-time orders to **3.29** when an order is only 1–3 days late, and to **≈1.7** when it is more than a week late. The share of 1–2 star reviews rises from **9%** (on time) to **32%** (1–3 days late) and **≈80%** (8+ days late).
11. **Small group, big impact:** late orders are only **≈7%** of orders but account for roughly **one third** of all 1–2 star reviews, so improving delivery-date accuracy is one of the clearest levers for customer satisfaction.

### Charts

Produced in [`notebooks/01_cleaning_eda.ipynb`](notebooks/01_cleaning_eda.ipynb).

![Monthly revenue and delivered orders](images/01_monthly_revenue.png)

![Top 10 product categories by revenue](images/02_top_categories.png)

![Average review score by delivery delay](images/03_delay_vs_score.png)

![Delivery time by customer state](images/04_delivery_by_state.png)

### Data limitations

- 2016 contains only three months with very few orders (1, 265 and 1), and November 2016 has no delivered orders, so month-over-month percentages in that period are not meaningful.
- Orders from September–October 2018 exist in the data but none are marked as delivered, so they are excluded from revenue figures.
- 8 orders are marked as delivered but have no delivery date. They are excluded from delivery-time metrics and from the Python analysis table (96,470 orders instead of 96,478).

## Expected Deliverables

- Cleaned and structured datasets
- Exploratory Data Analysis (EDA)
- Business-focused SQL queries
- Interactive Power BI dashboard
- Data-driven business recommendations

## Project Status

**In Progress**

This project is being developed as a practical business analytics portfolio case study.











---

**Author:** Kamran Hasanli  
**Focus:** Data Analytics | Business Intelligence | Financial Analytics
