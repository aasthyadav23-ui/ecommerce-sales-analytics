# E-Commerce Sales & Customer Analytics

End-to-end data analysis project using **Python, SQL (MySQL) and Power BI**, built on a real-world online retail transactions dataset.

![Dashboard](dashboard/dashboard_screenshot.png)

## Problem Statement

An online retailer wants to understand its sales performance, best-selling products, key markets and customer buying behaviour, so it can plan inventory, target high-value customers and reduce dependence on a single market.

## Dataset

- **Source:** [Online Retail Dataset, UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/352/online+retail)
- **Raw size:** 541,909 transactions, 8 columns (InvoiceNo, StockCode, Description, Quantity, InvoiceDate, UnitPrice, CustomerID, Country)
- **Period:** 01 Dec 2010 to 09 Dec 2011
- The raw file is not included in this repo because of its size. Download it from the link above and save it as `data/raw_data.csv` to re-run the notebooks.

## Tools Used

| Area | Tools |
|------|-------|
| Data cleaning and EDA | Python (Pandas, NumPy, Matplotlib, Seaborn), Jupyter Notebook |
| Database and queries | MySQL 8.0, MySQL Workbench |
| Dashboard | Power BI Desktop |
| Version control | Git, GitHub |

## Project Workflow

1. **Data exploration** (`notebooks/01_data_exploration.ipynb`): checked shape, data types, missing values and outliers. Found about 25% of rows without a CustomerID and negative quantities and prices (returns and adjustments).
2. **Data cleaning** (`notebooks/02_data_cleaning.ipynb`):
   - Dropped rows with missing CustomerID
   - Removed duplicate rows
   - Removed zero or negative Quantity and UnitPrice
   - Converted InvoiceDate to datetime and CustomerID to integer
   - Created `TotalPrice = Quantity x UnitPrice`
   - Result: **541,909 to 392,692 rows**
3. **Exploratory analysis** (`notebooks/03_eda_analysis.ipynb`): top products, monthly revenue trend, revenue by country, top customers.
4. **SQL analysis** (`sql/sql_queries.sql`): business queries for total revenue, top customers, monthly revenue, best-selling products and country-wise revenue.
5. **Dashboard** (`dashboard/dashboard.pbix`): interactive Power BI dashboard with KPI cards, charts, and country and date filters.

## Key Insights

- **Revenue:** about **£8.89M** across **18,532 orders** from **4,338 customers**.
- **Market concentration:** the **United Kingdom contributes about £7.2M (roughly 81%)** of revenue. Netherlands, EIRE, Germany and France are far behind, so the business depends heavily on one market.
- **Seasonality:** monthly revenue climbs from September and **peaks at about £1.15M in November** (holiday season). The drop at the end of the trend line is because the dataset ends on 09 Dec 2011, so December is incomplete, not a real decline.
- **Products:** best sellers by quantity are *Paper Craft, Little Birdie* and *Medium Ceramic Top Storage Jar* (80,000+ units each). Most top sellers are low-priced gift and home-decor items.
- **Customers:** the top customer (ID 14646) spent about **£280K**. The top 10 customers together contributed about £1.54M, which shows revenue concentration in a small group of high-value buyers.

## Business Recommendations

1. **Prepare inventory early for Q4.** Stock up on best-selling gift and decor items before September to capture the October to November peak.
2. **Launch a loyalty or B2B programme** for the top customers, since a small group drives a large share of revenue.
3. **Grow international markets** (Netherlands, EIRE, Germany, France) through targeted campaigns to reduce dependence on the UK.

## Repository Structure

```
ecommerce-sales-analytics/
├── data/
│   └── cleaned_data.csv
├── notebooks/
│   ├── 01_data_exploration.ipynb
│   ├── 02_data_cleaning.ipynb
│   └── 03_eda_analysis.ipynb
├── sql/
│   └── sql_queries.sql
├── dashboard/
│   ├── dashboard.pbix
│   └── dashboard_screenshot.png
└── README.md
```

## How to Run

1. Install Python 3 and run `pip install notebook pandas numpy matplotlib seaborn`
2. Download the dataset (link above) and place it in `data/raw_data.csv`
3. Open the notebooks in order (01, 02, 03) with `jupyter notebook`
4. Import the cleaned CSV generated in step 3 into MySQL and run `sql/sql_queries.sql`
5. Open `dashboard/dashboard.pbix` in Power BI Desktop

## Author

**Aasthaa**, final-year B.Sc. IT student
