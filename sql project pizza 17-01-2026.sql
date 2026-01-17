DROP TABLE PIZZA_SALES;

CREATE TABLE PIZZA_SALES (
	PIZZA_ID INTEGER PRIMARY KEY,
	ORDER_ID INTEGER NOT NULL,
	PIZZA_NAME_ID VARCHAR(50),
	QUANTITY INTEGER NOT NULL DEFAULT 1,
	ORDER_DATE DATE NOT NULL,
	ORDER_TIME TIME,
	UNIT_PRICE DECIMAL(8, 2) NOT NULL,
	TOTAL_PRICE DECIMAL(10, 2),
	PIZZA_SIZE VARCHAR(20),
	PIZZA_CATEGORY VARCHAR(50),
	PIZZA_INGREDIENTS TEXT,
	PIZZA_NAME VARCHAR(100)
);

COPY PIZZA_SALES (
	PIZZA_ID,
	ORDER_ID,
	PIZZA_NAME_ID,
	QUANTITY,
	ORDER_DATE,
	ORDER_TIME,
	UNIT_PRICE,
	TOTAL_PRICE,
	PIZZA_SIZE,
	PIZZA_CATEGORY,
	PIZZA_INGREDIENTS,
	PIZZA_NAME
)
FROM
	'd:/pizza_sales excel file.csv' CSV HEADER;

SELECT
	*
FROM
	PIZZA_SALES;

--------------------------------------------------------------------------------------
-- Total revenue
SELECT
	SUM(TOTAL_PRICE) AS TOTAL_SALES
FROM
	PIZZA_SALES;

-- result= 817860.05
----------------------------------------------------------------------------------
--Average order value
SELECT
	CAST(
		SUM(TOTAL_PRICE) / COUNT(DISTINCT (ORDER_ID)) AS DECIMAL(10, 2)
	) AS AOV
FROM
	PIZZA_SALES;

-- result =  38.31
--------------------------------------------------------------------------------
-- Toatal pizzas sold
SELECT
	SUM(QUANTITY) AS TOTAL_PIZZA_SOLD
FROM
	PIZZA_SALES;

-- result = 49574
-------------------------------------------------------------------------------------
-- total order placed
SELECT
	COUNT(DISTINCT (ORDER_ID)) AS TOTAL_ORDER_PLACED
FROM
	PIZZA_SALES;

-- result = 21350
------------------------------------------------------------------------------
-- average pizza per order
SELECT
	CAST(
		CAST(SUM(QUANTITY) AS DECIMAL(10, 2)) / CAST(COUNT(DISTINCT (ORDER_ID)) AS DECIMAL(10, 2)) AS DECIMAL(10, 2)
	) AS APPO
FROM
	PIZZA_SALES;

-- result = 2.32
----------------------------------------------------------------------------------------------------------------------------------------------------
--daily trnd of order
SELECT
	TO_CHAR(ORDER_DATE, 'Day') AS ORDER_DAY,
	COUNT(DISTINCT (ORDER_ID)) AS TOTAL_ORDERS
FROM
	PIZZA_SALES
GROUP BY
	TO_CHAR(ORDER_DATE, 'Day')
ORDER BY
	ORDER_DAY ASC;

--------------------------------------------------------------------------------------
-- hourly trend peak hours
SELECT
	DATE_PART('hour', ORDER_TIME) AS HOURLY_TREND,
	COUNT(DISTINCT (ORDER_ID)) AS TOTAL_ORDER
FROM
	PIZZA_SALES
GROUP BY
	HOURLY_TREND
ORDER BY
	TOTAL_ORDER DESC
LIMIT
	3;

/* result peak hours
12	2520
13	2455
18	2399   */
------------------------------------------------------------------------------------------
--percentage of sale by pizza category
SELECT
	PIZZA_CATEGORY,
	CAST(
		SUM(TOTAL_PRICE) * 100 / (
			SELECT
				SUM(TOTAL_PRICE)
			FROM
				PIZZA_SALES
		) AS DECIMAL(10, 2)
	)
FROM
	PIZZA_SALES
GROUP BY
	PIZZA_CATEGORY;

/* result= "Supreme"	25.46
"Chicken"	23.96
"Classic"	26.91
"Veggie"	23.68     */
------------------------------------------------------------------------------------------------
--percentage of sale by pizza size
SELECT
	PIZZA_SIZE,
	CAST(
		SUM(TOTAL_PRICE) * 100 / (
			SELECT
				SUM(TOTAL_PRICE)
			FROM
				PIZZA_SALES
		) AS DECIMAL(10, 2)
	) AS PBS
FROM
	PIZZA_SALES
GROUP BY
	PIZZA_SIZE
ORDER BY
	PBS DESC;

/*result= "L"	45.89
"M"	30.49
"S"	21.77
"XL"	1.72
"XXL"	0.12   */
-----------------------------------------------------------------------------------------------



-- top seller pizzas
SELECT
	PIZZA_NAME,
	SUM(QUANTITY)
FROM
	PIZZA_SALES
GROUP BY DISTINCT
	(PIZZA_NAME)
ORDER BY
	SUM(QUANTITY) DESC
LIMIT
	5;
/* result = "The Classic Deluxe Pizza"	2453
 			"The Barbecue Chicken Pizza"	2432
			"The Hawaiian Pizza"	2422
			"The Pepperoni Pizza"	2418
			"The Thai Chicken Pizza"	2371   */
----------------------------------------------------------------------------------------------






