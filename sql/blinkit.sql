create database blinkitdb;

use blinkitdb;

select * from blinkitdata;

UPDATE BlinkITData
SET Item_Fat_Content=
CASE
WHEN Item_Fat_Content IN ('LF','low fat') THEN 'Low Fat'
WHEN Item_Fat_Content= 'reg' THEN 'Regular'
ELSE Item_Fat_Content
END;

SELECT DISTINCT(Item_Fat_Content) from BlinkITData;

--Total Sales
SELECT CONCAT(CAST(SUM(Total_Sales)/1000000.0 AS DECIMAL(10,2)),'M') As
Total_Sales_inMillions FROM BlinkITData;

--Average Sales
SELECT CAST(AVG(Total_Sales) AS DECIMAL(10,1)) As Average_Sales FROM
BlinkITData;

--Number of Items sold
SELECT COUNT(*) AS Number_of_items FROM BlinkITData;

---Average Rating
SELECT CAST(AVG(Rating) AS DECIMAL(10,1)) As Average_Rating FROM BlinkITData;

--Total sales, Avg sales, no of items, avg ratingby fat content

SELECT Item_Fat_Content,
       CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
       CAST(AVG(Total_Sales) AS DECIMAL(10,1)) As Average_Sales,
       COUNT(*) AS Number_of_items,
       CAST(AVG(Rating) AS DECIMAL(10,2)) As Average_Rating
FROM BlinkITData
GROUP BY Item_Fat_Content
order by Total_Sales desc;

--Total sales, Avg sales, no of items, avg ratingby ItemType
SELECT Item_Type,
       CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
       CAST(AVG(Total_Sales) AS DECIMAL(10,1)) As Average_Sales,
       COUNT(*) AS Number_of_items,
       CAST(AVG(Rating) AS DECIMAL(10,2)) As Average_Rating
FROM BlinkITData
GROUP BY Item_Type
order by Total_Sales desc;


--To find the top 5 item types

SELECT TOP 5 Item_Type,
       CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
       CAST(AVG(Total_Sales) AS DECIMAL(10,1)) As Average_Sales,
       COUNT(*) AS Number_of_items,
       CAST(AVG(Rating) AS DECIMAL(10,2)) As Average_Rating
FROM BlinkITData
GROUP BY Item_Type
order by Total_Sales desc;


--To find the bottom 5 item types

SELECT TOP 5 Item_Type,
        CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
        CAST(AVG(Total_Sales) AS DECIMAL(10,1)) As Average_Sales,
        COUNT(*) AS Number_of_items,
        CAST(AVG(Rating) AS DECIMAL(10,2)) As Average_Rating
FROM BlinkITData
GROUP BY Item_Type
order by Total_Sales asc;

-- Fat Content by Outlet for Total Sales
SELECT Outlet_Location_Type,
             ISNULL([Low Fat], 0) AS Low_Fat,
             ISNULL([Regular], 0) AS Regular
             FROM
             (
                   SELECT Outlet_Location_Type, Item_Fat_Content,
                   CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Sales
                   FROM BlinkITData
                   GROUP BY Outlet_Location_Type, Item_Fat_Content
             ) AS SourceTable
PIVOT
            (
               SUM(sales)
               FOR item_fat_content in ([Low Fat],[Regular])
             )
As PIVOTTABLE
order by Outlet_Location_Type;


--Total Sales by Outlet Establishment:

SELECT Outlet_Establishment_Year,
       CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_sales,
       CAST(AVG(Total_Sales) AS DECIMAL(10,1)) As Average_Sales,
       COUNT(*) AS Number_of_items,
       CAST(AVG(Rating) AS DECIMAL(10,2)) As Average_Rating
FROM BlinkITData
GROUP BY Outlet_Establishment_Year
order by Outlet_Establishment_Year;

--Percentage of Sales by Outlet Size:

SELECT Outlet_Size,
       CONCAT(CAST((SUM(Total_Sales)*100.0/SUM(SUM(Total_Sales)) over()) AS
       DECIMAL(10,2)),'%') AS Sales_pct
FROM BlinkITData
GROUP BY Outlet_Size
ORDER BY Sales_pct DESC;

--Sales by outlet location

SELECT Outlet_Location_Type, CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Sum_of_sales
FROM BlinkITData
GROUP BY Outlet_Location_Type
order by Sum_of_sales desc;

--All Metrics by Outlet Type:

SELECT Outlet_Type,
       CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS sales,
       CAST(AVG(Total_Sales) AS DECIMAL(10,1)) As Average_Sales,
       COUNT(*) AS Number_of_items,
       CAST(AVG(Rating) AS DECIMAL(10,2)) As Average_Rating
FROM BlinkITData
GROUP BY Outlet_Type
ORDER BY sales DESC;


