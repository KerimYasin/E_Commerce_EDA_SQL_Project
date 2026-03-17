Exploratory Data Analysis with SQL: E-Commerce Sales Analysis
A SQL project analyzing transnational retail data from a UK-based and registered non-store online retail dataset. This project demonstrates my ability to write production-quality analytical SQL, design efficient queries, and translate business questions into data-driven insights.

🧾 Executive Summary (For Hiring Managers)
Project Scope: Built 3 analytical queries answering core questions about e-commerce sales performance, customer geography, and product profitability.

Data Modeling: Transformed a raw flat file (data.csv with 541K+ rows) into a Star Schema architecture, executing multi-table JOINs between fact and dimension tables.

Analytics: Applied aggregations, filtering, and sorting to uncover the highest-volume countries, top revenue-generating products, and optimal items balancing sales volume and pricing.

Outcomes: Delivered actionable business insights regarding market penetration, data quality issues (dirty data), and inventory optimization strategies.

If you only have a minute, review these:

1_top_volume_countries.sql – Geographic demand analysis with multi-table joins.

2_top_revenue_products.sql – Aggregated financial and revenue analysis.

3_optimal_products.sql – Combined volume/revenue optimization query exposing data anomalies.

🧩 Problem and Context
E-commerce data analysts and business intelligence teams need to answer operational questions such as:

🌍 Market Demand: Which countries purchase the highest volume of items?

💰 Revenue Drivers: Which products generate the highest total revenue for the business?

⚖️ The Best Balance: What are the most "optimal" products balancing high sales volume and pricing?

This project analyzes a data warehouse built using Star Schema design. The warehouse structure consists of:

Fact Table: sales_fact - The central table containing transaction details (Invoice numbers, quantities, prices, dates).

Dimension Tables:

customers_dim - Customer catalog containing unique IDs and their geographical locations (Country).

products_dim - Product catalog containing unique stock codes and descriptions.

By querying across these interconnected tables, I extracted insights into global demand, product profitability, and identified critical data quality anomalies within the system.

🧰 Tech Stack
🐤 Query Engine: DuckDB / MotherDuck for fast OLAP-style analytical queries.

🧮 Language: SQL (ANSI style with analytical functions).

📊 Data Model: Star Schema with Fact table + Dimension tables.

🛠️ Development: VS Code for SQL editing + Terminal for DuckDB CLI.

📦 Version Control: Git/GitHub for versioned SQL scripts.

📂 Repository Structure
Plaintext
E_Commerce_EDA/
├── 1_top_volume_countries.sql    # Geographic volume analysis
├── 2_top_revenue_products.sql    # Financial revenue analysis
├── 3_optimal_products.sql        # Combined volume/revenue optimization
└── README.md                     # You are here
🏗 Analysis Overview
Query Structure
Top Volume Countries – Identifies the top 10 countries by total product quantity ordered, highlighting the core markets.

Top Revenue Products – Analyzes the highest revenue-generating products by multiplying quantity by unit price.

Optimal Products – Combines total quantity sold with total price accumulation to identify high-turnover "star products".

Key Findings
🇬🇧 The Core Market: The United Kingdom is the undeniable core of the business, accounting for over 4 million items purchased—vastly outperforming international markets.

🌍 International Expansion: The Netherlands, EIRE, and Germany represent the strongest international growth opportunities for targeted marketing.

⚠️ Data Quality Alert: The dataset contains significant operational noise. System artifacts such as 'NULL', 'check', 'damages', and 'mailout' dominate the highest volume and revenue metrics, indicating that a robust data cleaning pipeline is mandatory before building business-facing dashboards.

🌟 True Star Products: Looking past the dirty data, decorative and event-based home goods (e.g., 'JUMBO BAG RED RETROSPOT' and 'POPCORN HOLDER') are the actual core drivers of product volume and revenue.

💻 SQL Skills Demonstrated
Query Design and Optimization
Complex Joins: Multi-table INNER JOIN operations between sales_fact, customers_dim, and products_dim.

Aggregations: COUNT(DISTINCT), SUM() for statistical and financial analysis.

Filtering: WHERE clauses handling mathematical logic (e.g., Quantity > 0 to exclude refunds/returns).

Sorting and Limiting: Top-N analysis with ORDER BY ... DESC and LIMIT for executive reporting.

Data Analysis Techniques
Grouping: GROUP BY for categorical analysis by Country and Product Description.

Calculated Metrics: Combining columns mathematically (Quantity * UnitPrice) to derive Gross Revenue.

Data Quality Identification: Utilizing EDA to expose database tracking errors, missing values (NULL), and non-sales operational records (e.g., 'DOTCOM POSTAGE').