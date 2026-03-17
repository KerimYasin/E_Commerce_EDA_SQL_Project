/*
Question: Which countries purchase the highest volume of items?
- Join sales_fact to customers_dim on CustomerID.
- Calculate the total quantity of items purchased per country.
- Identify the top 10 countries by total product volume.
- Why? Highlights the regions driving the most product volume, providing critical 
    insights for supply chain optimization, inventory management, and logistics planning.
*/

SELECT 
    customer.Country,
    SUM(sales.Quantity) AS total_orders
FROM customers_dim AS customer
JOIN sales_fact AS sales 
    ON customer.CustomerID = sales.CustomerID
GROUP BY
    customer.Country
ORDER BY
    total_orders DESC
LIMIT 100;

/*
Here's the breakdown of the countries with the highest item volumes:
The United Kingdom dominates the market completely, with over 4 million items purchased, which is leaps and bounds ahead of any other region.
The Netherlands and EIRE follow as the strongest international volume drivers, with ~200K and ~136K items respectively.
Major European markets like Germany and France show solid volume (around 110K-117K items), while Australia stands out as the highest-volume non-European market.

Key takeaways:
- The United Kingdom is the undeniable core of the business in terms of raw product volume.
- The Netherlands punches above its weight, leading the international pack in item volume.
- EIRE, Germany, and France form a solid secondary tier of high-volume European markets.
- Australia's strong showing (~84K items) proves significant long-distance logistics and demand outside of Europe.
- The remaining top 10 markets (Sweden, Switzerland, Spain, Belgium) provide steady, predictable volume around the 25K-35K range.

┌────────────────┬──────────────┐
│    Country     │ total_orders │
│    varchar     │    int128    │
├────────────────┼──────────────┤
│ United Kingdom │      4008533 │
│ Netherlands    │       200128 │
│ EIRE           │       136329 │
│ Germany        │       117448 │
│ France         │       109848 │
│ Australia      │        84303 │
│ Sweden         │        35637 │
│ Switzerland    │        30006 │
│ Spain          │        29619 │
│ Belgium        │        26449 │
├────────────────┴──────────────┤
│ 10 rows             2 columns │
└───────────────────────────────┘
*/