SELECT TOP (1000) [Region]
      ,[Country]
      ,[Item_Type]
      ,[Sales_Channel]
      ,[Order_Priority]
      ,[Order_Date]
      ,[Order_ID]
      ,[Ship_Date]
      ,[Units_Sold]
      ,[Unit_Price]
      ,[Unit_Cost]
      ,[Total_Revenue]
      ,[Total_Cost]
      ,[Total_Profit]
 FROM [1000_Sales_Records].[dbo].[1000 Sales Records]

 --Group by Country and Item_Type(Add a grand total row ( () = no grouping = total of all rows))
 /* East	NULL	250 ? subtotal for East
West	NULL	200 ? subtotal for West
NULL	NULL	450 ? grand total */
SELECT 
    Country, 
    Item_Type, 
    SUM(Total_Revenue) AS Total_Revenue
FROM [1000_Sales_Records].[dbo].[1000 Sales Records]
GROUP BY GROUPING SETS ((Country, Item_Type), ())
HAVING SUM(Total_Revenue) > 1000;--see at bottom rows

--GROUP BY CUBE(Country, Item_Type) gives: Group by both,Subtotals for each,Grand total
/* East	NULL	250 ? subtotal for East
West	NULL	200 ? subtotal for West
NULL	A	300 ? subtotal for A
NULL	B	150 ? subtotal for B
NULL	NULL	450 ? grand total */
SELECT 
    Country, 
    Item_Type, 
    SUM(Total_Revenue) AS Total_Revenue
FROM [1000_Sales_Records].[dbo].[1000 Sales Records]
GROUP BY CUBE (Country, Item_Type)
HAVING SUM(Total_Revenue) > 1000;--see at individual items bottom rows

/*East	NULL	250 ? subtotal for East
West	A	200
West	NULL	200 ? subtotal for West
NULL	NULL	450 ? grand total  (this is for rollup*/
SELECT 
    Country, 
    Item_Type, 
    SUM(Total_Revenue) AS Total_Revenue
FROM [1000_Sales_Records].[dbo].[1000 Sales Records]
GROUP BY ROLLUP (Country, Item_Type);--see at individual items bottom rows


--'ALL REGIONS' is a human-readable label 
--used in place of NULL to clearly show that a row is a subtotal or total across all regions.

SELECT 
    COALESCE(Region, 'ALL REGIONS') AS Region,
    COALESCE(Item_Type, 'ALL PRODUCTS') AS Product,
    SUM(Total_Revenue) AS TotalRevenue
FROM [1000_Sales_Records].[dbo].[1000 Sales Records]
GROUP BY CUBE (Region, Item_Type);



--1. Findout Top 5 Most Profitable Orders.
SELECT TOP(5)*  FROM [1000_Sales_Records].[dbo].[1000 Sales Records]
ORDER BY Total_Profit DESC;
--2. Total Revenue by Country
SELECT Country, SUM(Total_Revenue) AS SUM_Revenue  FROM [1000_Sales_Records].[dbo].[1000 Sales Records]
GROUP BY Country
ORDER BY  SUM_Revenue DESC;

--3. Total Units Sold by Item Type
SELECT Item_type,SUM(Units_sold) AS SUM_SOLD  FROM [1000_Sales_Records].[dbo].[1000 Sales Records]
GROUP BY Item_Type
ORDER BY SUM_SOLD DESC;

--4. Sales by Sales Channel
SELECT Sales_Channel,SUM(Units_Sold*Unit_price) AS SUM_Sales  FROM [1000_Sales_Records].[dbo].[1000 Sales Records]
GROUP BY Sales_Channel
ORDER BY  SUM_Sales;

--or
SELECT 
    [Sales_Channel],
    SUM([Total_Revenue]) AS Revenue,
    SUM([Units_Sold]) AS Units
 FROM [1000_Sales_Records].[dbo].[1000 Sales Records]
GROUP BY [Sales_Channel];

--5. Monthly Sales Trend
SELECT
	FORMAT(order_date,'MM-yyyy') AS MONTH_new
	,SUM(TOTAL_Revenue) AS SUM_Revenue
 FROM [1000_Sales_Records].[dbo].[1000 Sales Records]
GROUP BY FORMAT(order_date,'MM-yyyy')
ORDER BY MONTH_new;
--or
SELECT 
    FORMAT([Order_Date], 'yyyy-MM') AS Month,
    SUM([Total_Revenue]) AS Revenue
 FROM [1000_Sales_Records].[dbo].[1000 Sales Records]
GROUP BY FORMAT([Order_Date], 'yyyy-MM')
ORDER BY Month;

--6. High-Priority Orders (H, C)
SELECT 
    [Order_ID],
	[Item_Type],
    [Order_Priority],
    [Country],
    [Total_Profit]
 FROM [1000_Sales_Records].[dbo].[1000 Sales Records]
WHERE [Order_Priority] IN ('H', 'C')
ORDER BY [Total_Profit] DESC;

--7. Top 3 Countries by Total Profit
SELECT TOP 3 Country,SUM(Total_Profit) AS SUM_Profit  FROM [1000_Sales_Records].[dbo].[1000 Sales Records]
GROUP BY Country
ORDER BY SUM_Profit DESC;
--Or
SELECT TOP (3) Country,SUM(Total_Profit) AS SUM_Profit  FROM [1000_Sales_Records].[dbo].[1000 Sales Records]
GROUP BY Country
ORDER BY SUM_Profit DESC;

--8. Average Profit per Unit by Item Type
SELECT TOP(5)* FROM [new_wordpopulation].[dbo].[1000 Sales Records]
SELECT Item_Type, AVG(Total_profit*Units_Sold) AS AVGERAGE_Profit
 FROM [1000_Sales_Records].[dbo].[1000 Sales Records]
GROUP BY Item_Type
ORDER BY AVGERAGE_Profit DESC;--not perfect

--Or

SELECT 
    [Item_Type],
    AVG([Total_Profit] * 1.0 / NULLIF([Units_Sold], 0)) AS AvgProfitPerUnit
 FROM [1000_Sales_Records].[dbo].[1000 Sales Records]
GROUP BY [Item_Type]
ORDER BY AvgProfitPerUnit DESC;--perfect


 --9. Orders with Negative Profit (if any)
 SELECT*  FROM [1000_Sales_Records].[dbo].[1000 Sales Records]
 WHERE Total_Profit<0;
-- 10. Top 5 Item Types by Average Revenue per Unit
SELECT TOP 5 Item_Type,AVG(Total_Revenue*1.0/NULLIF(Units_Sold,0)) AS AVERAGE_REVE_PER_UNIT
 FROM [1000_Sales_Records].[dbo].[1000 Sales Records]
GROUP BY Item_Type
ORDER BY AVERAGE_REVE_PER_UNIT DESC;
--11. Orders Delivered Late
SELECT TOP(5)* FROM [new_wordpopulation].[dbo].[1000 Sales Records]
SELECT *  FROM [1000_Sales_Records].[dbo].[1000 Sales Records]
WHERE Ship_Date<Order_Date;--This Rare case and logically incorrect bsc order happends after shipment

--12. Orders Delivered Late (Ship_Date on or after order_date)
SELECT* FROM [1000_Sales_Records].[dbo].[1000 Sales Records]
WHERE Ship_Date >=Order_Date;
--13. Total Orders per Region
SELECT 
    [Region],
    COUNT(*) AS TotalOrders FROM [1000_Sales_Records].[dbo].[1000 Sales Records]
GROUP BY [Region]
ORDER BY TotalOrders DESC;

--14. Top 3 Countries by Units Sold
SELECT TOP 3 Country,SUM(Units_sold) AS Units_Sold FROM [1000_Sales_Records].[dbo].[1000 Sales Records]
GROUP BY Country
ORDER BY Units_Sold DESC;

--15.Average Cost per Unit by Sales Channel

SELECT 
    [Sales_Channel],
    AVG([Unit_Cost]) AS AvgCost
FROM [1000_Sales_Records].[dbo].[1000 Sales Records]
GROUP BY [Sales_Channel];


--16.Revenue and Profit by Year
SELECT 
    YEAR([Order_Date]) AS Year,
    SUM([Total_Revenue]) AS Revenue,
    SUM([Total_Profit]) AS Profit
FROM [1000_Sales_Records].[dbo].[1000 Sales Records]
GROUP BY YEAR([Order_Date])
ORDER BY Year;

--17.Average Shipping Time (in Days)
SELECT 
    AVG(DATEDIFF(DAY, [Order_Date], [Ship_Date])) AS AvgShippingTimeDays
FROM [1000_Sales_Records].[dbo].[1000 Sales Records];

--18. Item Types with High Profit Margin

SELECT 
    Item_Type, 
    SUM(Total_Profit) AS High_Profit
FROM 
    [1000_Sales_Records].[dbo].[1000 Sales Records]
GROUP BY  
    Item_Type
ORDER BY 
    High_Profit DESC;


--19.Count of Orders by Priority Level
SELECT 
    [Order_Priority],
    COUNT(*) AS NumOrders
FROM [1000_Sales_Records].[dbo].[1000 Sales Records]
GROUP BY [Order_Priority]
ORDER BY NumOrders DESC;


--20.Total Average Cost per Unit by Sales Channel
SELECT 
    Sales_Channel,
    SUM(Total_Cost) * 1.0 / NULLIF(SUM(Units_Sold), 0) AS Avg_Cost_Per_Unit
FROM 
    [1000_Sales_Records].[dbo].[1000 Sales Records]
GROUP BY 
    Sales_Channel
ORDER BY 
    Avg_Cost_Per_Unit;




