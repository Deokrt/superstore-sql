
WITH sub_totals AS (
    SELECT 
        "Category", 
        "Sub-Category",
        SUM(Sales) AS sub_sales
    FROM train
    GROUP BY "Category", "Sub-Category"
)
SELECT 
    "Category",
    "Sub-Category",
    ROUND(sub_sales, 2) AS sub_sales,
    ROUND((sub_sales * 100.0) / SUM(sub_sales) OVER (), 2) AS pct_of_total
FROM sub_totals
ORDER BY sub_sales DESC;