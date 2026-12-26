-- Question: How does monthly revenue change over time, and in which months does it drop vs. the previous month?
-- Engine: SQLite (DB Browser for SQLite)
-- Notes: Order Date is stored as DD/MM/YYYY text; first month returns 0 for pct_change.

WITH dates AS (
  SELECT
    SUBSTR("Order Date", 7, 4) AS Order_Year,
    SUBSTR("Order Date", 4, 2) AS Order_Month,
    round (SUM(Sales),3) AS Total_sales
  FROM train
  GROUP BY Order_Year, Order_Month
),
Prev_M AS (
  SELECT
    Order_Year,
    Order_Month,
    Total_sales,
     LAG(total_sales) OVER (
      ORDER BY Order_Year, Order_Month
    ) AS Prev_Month
  FROM dates
)
SELECT
  Order_Year,
  Order_Month,
  Total_sales,
  Prev_Month,
  ROUND (total_sales - Prev_Month,3) AS Diff,
  CASE 
      WHEN Prev_Month IS NULL  Or Prev_Month = 0 THEN 0 
	  ELSE ROUND( (total_sales - Prev_Month) * 100/ Prev_Month,2) 
	  END as pct_change,
  CASE 
   WHEN Prev_Month IS NULL THEN 'First Month'
    WHEN Total_sales < Prev_Month THEN 'Drop'
    WHEN Total_sales > Prev_Month THEN 'Rise'
    ELSE 'Flat'
	  End as Trend_Status
FROM Prev_M

Order By  Order_Year,
		  Order_Month;
		  
		  