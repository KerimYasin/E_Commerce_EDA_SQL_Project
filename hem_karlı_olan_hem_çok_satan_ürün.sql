/*
Question: What are the most "optimal" products balancing high sales volume and pricing?
- Join sales_fact to products_dim on StockCode.
- Calculate the total quantity sold and the sum of unit prices for each product.
- Group by product description and order by total quantity to find the highest-moving items.
- Why? Identifies "star products" that move fast in inventory, helping the business balance 
    high-volume sales with pricing strategies, while further exposing inventory tracking errors.
*/

SELECT 
    product.Description,
    SUM(sales.Quantity) AS total_quantity,
    SUM(sales.UnitPrice) AS total_unit_price
FROM
    products_dim AS product
JOIN   
    sales_fact AS sales ON product.StockCode = sales.StockCode
GROUP BY
    product.Description
ORDER BY
    total_quantity DESC, total_unit_price DESC
LIMIT 10;

/*
Here's the breakdown of the highest-volume products and their pricing accumulation:
Once again, the raw data reveals operational noise. System artifacts and inventory adjustments such as 'NULL' (735K+ items), 'check', '?', 'damaged', 'damages', and 'mailout' dominate the highest volume metrics. 
Looking past the dirty data, the true top-selling physical products are Popcorn Holders (both regular and small, moving ~56K units), 'WORLD WAR 2 GLIDERS ASSTD DESIGNS' (~53K units), and the 'JUMBO BAG RED RETROSPOT' (~47K units).

Key takeaways:
- Persistent Data Quality Issues: The volume metrics are heavily skewed by non-sales records (e.g., 'damaged' and 'check'). A data cleaning step is mandatory before building business-facing dashboards.
- High Volume vs. Low Value: The 'WORLD WAR 2 GLIDERS' move massive volume (53K+ units) but accumulate very little in unit price sum (173.38), indicating they are low-cost, high-turnover items.
- The True Star Product: The 'JUMBO BAG RED RETROSPOT' shows a much healthier balance, driving extremely high volume (47K+ units) while maintaining a strong price accumulation (5333.30). 
- Next Steps for Pipeline: To find the ultimate "optimal" metric, the production ETL pipeline should calculate true revenue (Quantity * UnitPrice) and filter out non-product descriptions.

┌───────────────────────────────────┬────────────────┬────────────────────┐
│            Description            │ total_quantity │  total_unit_price  │
│              varchar              │     int128     │       double       │
├───────────────────────────────────┼────────────────┼────────────────────┤
│ NULL                              │         735651 │  575614.3600000055 │
│ check                             │         205133 │  62998.35000000114 │
│ ?                                 │         109481 │ 48938.420000000144 │
│ damaged                           │          64444 │ 14344.730000000027 │
│ POPCORN HOLDER                    │          56450 │  1527.110000000001 │
│ SMALL POPCORN HOLDER              │          56450 │  1527.110000000001 │
│ WORLD WAR 2 GLIDERS ASSTD DESIGNS │          53847 │ 173.38999999999976 │
│ JUMBO BAG RED RETROSPOT           │          47363 │  5333.300000000011 │
│ damages                           │          45266 │ 53457.190000000286 │
│ mailout                           │          44082 │  6993.600000000004 │
├───────────────────────────────────┴────────────────┴────────────────────┤
│ 10 rows                                                       3 columns │
└─────────────────────────────────────────────────────────────────────────┘
*/