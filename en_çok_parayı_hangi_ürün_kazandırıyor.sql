/*
Question: Which products generate the highest total revenue for the business?
- Join sales_fact to products_dim on StockCode.
- Calculate total revenue by multiplying Quantity by UnitPrice for each transaction.
- Group by product description and identify the top 10 revenue-generating items.
- Why? Highlights the most financially valuable products to drive pricing strategies, 
    marketing focus, and inventory investment, while also exposing potential data quality issues.
*/

SELECT 
    product.Description,
    SUM(sales.Quantity * sales.UnitPrice) AS total_revenue
FROM
    products_dim AS product
JOIN
    sales_fact AS sales ON product.StockCode = sales.StockCode
GROUP BY
    product.Description
ORDER BY
    total_revenue DESC
LIMIT 10;

/*
Here's the breakdown of the top revenue-generating items:
The raw results immediately reveal significant data quality and operational issues. The top spots are dominated by system adjustments and missing data, such as 'NULL' (generating over £2M in calculated revenue), '?', 'check', 'damages', and 'faulty'. 
Additionally, 'DOTCOM POSTAGE' appears as a massive revenue driver (~£206K), representing shipping fees rather than physical merchandise. 
Filtering out these operational artifacts, the true top-selling physical products are the REGENCY CAKESTAND 3 TIER (~£164K), WHITE HANGING HEART T-LIGHT HOLDER (~£99K), and PARTY BUNTING (~£98K).

Key takeaways:
- Data Quality Alert: The dataset contains dirty records (system checks, damaged inventory logs) that distort financial reporting. A robust data cleaning pipeline (filtering out non-product descriptions and negative quantities) is required.
- Service vs. Product Revenue: 'DOTCOM POSTAGE' accounts for a massive chunk of gross revenue, indicating that shipping costs/revenues should be modeled as a separate dimension.
- True Star Products: Decorative and event-based home goods (Cakestands, T-Light Holders, Bunting) are the actual core drivers of product revenue.
- Next Steps for ETL: Future data marts should implement a `WHERE Quantity > 0 AND UnitPrice > 0` filter and exclude operational descriptions to provide clean reporting to the business.

┌────────────────────────────────────┬────────────────────┐
│            Description             │   total_revenue    │
│              varchar               │       double       │
├────────────────────────────────────┼────────────────────┤
│ NULL                               │ 2044793.5700000518 │     
│ ?                                  │  328368.7899999996 │     
│ check                              │  326527.3399999974 │     
│ damages                            │ 252793.60999999923 │     
│ DOTCOM POSTAGE                     │ 206245.47999999998 │     
│ faulty                             │ 164762.18999999986 │     
│ REGENCY CAKESTAND 3 TIER           │ 164762.18999999986 │     
│ damaged                            │   99850.5200000007 │     
│ WHITE HANGING HEART T-LIGHT HOLDER │  99846.98000000027 │     
│ PARTY BUNTING                      │           98302.98 │     
├────────────────────────────────────┴────────────────────┤
│ 10 rows                                       2 columns │
└─────────────────────────────────────────────────────────┘
*/