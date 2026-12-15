--Total Sales--
SELECT ROUND(SUM(sales)::numeric, 2) FROM blinkit_grocery

--Average Sales--
SELECT ROUND(AVG(sales)::numeric, 2) FROM blinkit_grocery

--No of items--
SELECT COUNT(*) FROM blinkit_grocery

--Average Rating--
SELECT ROUND(AVG(rating)::numeric,2) FROM blinkit_grocery

--Total Sales by Item Fat Content--
SELECT
	item_fat_content,
	ROUND(SUM(sales)::numeric,2) AS Sales_by_ITF
FROM blinkit_grocery
GROUP BY item_fat_content
ORDER BY 
	Sales_by_ITF DESC


SELECT * FROM blinkit_grocery

--Total Sales by Item type--
SELECT 
	item_type,
	ROUND(SUM(sales)::numeric,2) AS Sales_by_item_type
FROM
	blinkit_grocery
GROUP BY
	item_type
ORDER BY 
	Sales_by_item_type DESC

--Fat Content by Outlet for Total Sales--
SELECT
    Outlet_Location_Type,

    SUM(CASE
        WHEN Item_Fat_Content = 'Low Fat'
        THEN sales
        ELSE 0
    END) AS Low_Fat,

    SUM(CASE
        WHEN Item_Fat_Content = 'Regular'
        THEN sales
        ELSE 0
    END) AS Regular

FROM blinkit_grocery

GROUP BY Outlet_Location_Type

ORDER BY Outlet_Location_Type;

--*-------------*-*----------------*--

SELECT 
	outlet_location_type,
	ROUND(
		SUM(sales)
		FILTER(
			WHERE item_fat_content = 'Low Fat'
		)::numeric,2
	) AS LowFat,
	ROUND(
		SUM(sales)
		FILTER(
			WHERE item_fat_content = 'Regular'
		)::numeric,2
	) AS Regular
FROM blinkit_grocery
GROUP BY outlet_location_type
ORDER BY outlet_location_type

--Total Sales by Outlet Establishment--
SELECT 
	outlet_establishment_year,
	ROUND(SUM(sales)::numeric,2) AS Sales_by_yearfound
FROM
	blinkit_grocery
GROUP BY
	outlet_establishment_year
ORDER BY
	outlet_establishment_year


--Percentage of Sales by Outlet Size--
SELECT 
    Outlet_Size, 
    ROUND(SUM(Sales)::numeric,2) AS Total_Sales,
    ROUND((SUM(Sales) * 100.0 / SUM(SUM(Sales)) OVER())::numeric,2) AS Sales_Percentage
FROM blinkit_grocery
GROUP BY Outlet_Size
ORDER BY Total_Sales DESC;


--Sales by Outlet Location--
SELECT 
	outlet_location_type,
	ROUND(SUM(Sales)::numeric,2) AS Total_Sales
FROM blinkit_grocery
GROUP BY outlet_location_type
ORDER BY Total_Sales DESC



--All Metrics by Outlet Type--
SELECT
	outlet_type,
	ROUND(SUM(Sales)::numeric,2) AS Total_Sales,
	ROUND(AVG(sales)::numeric, 2) AS Avg_Sales,
	COUNT(*) AS No_of_items,
	ROUND(AVG(rating)::numeric,2) AS Avg_Rating,
	ROUND(AVG(item_visibility)::numeric,2) AS Avg_Item_Visibility
FROM 
	blinkit_grocery
GROUP BY 
	outlet_type
ORDER BY
	outlet_type