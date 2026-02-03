use BikeStores;

SELECT * FROM [sales].[order_items];

SELECT
    SUM(quantity * list_price) order_value,
	CASE
		WHEN SUM(quantity * list_price) <= 500 THEN 'V.LOW'
		WHEN SUM(quantity * list_price) <= 1000 THEN 'LOW'
		WHEN SUM(quantity * list_price) <= 5000 THEN 'MEDIUM'
		WHEN SUM(quantity * list_price) <= 10000 THEN 'HIGH'
	END AS  p_category
	FROM [sales].[order_items];



SELECT    
    SUM(quantity * list_price) order_value,
    CASE
        WHEN SUM(quantity * list_price) <= 500 
            THEN 'Very Low'
        WHEN SUM(quantity * list_price) > 500 AND 
            SUM(quantity * list_price) <= 1000 
            THEN 'Low'
        WHEN SUM(quantity * list_price) > 1000 AND 
            SUM(quantity * list_price) <= 5000 
            THEN 'Medium'
        WHEN SUM(quantity * list_price) > 5000 AND 
            SUM(quantity * list_price) <= 10000 
            THEN 'High'
        WHEN SUM(quantity * list_price) > 10000 
            THEN 'Very High'
    END order_priority
FROM [sales].[order_items];

SELECT * FROM sales.customers;

SELECT
	first_name,
	last_name,
	COALESCE(phone,'N/A') AS phone
FROM sales.customers;

--return first value if not same else return null
SELECT NULLIF(20,10);

SELECT NULLIF('NULL','NULL');

CREATE DATABASE MISC;

DROP TABLE IF EXISTS t1;
CREATE TABLE t1 (
    id INT IDENTITY(1, 1), 
    a  INT, 
    b  INT, 
    PRIMARY KEY(id)
);


INSERT INTO
    t1(a,b)
VALUES
    (1,1),
    (1,2),
    (1,3),
    (2,1),
    (1,2),
    (1,3),
    (2,1),
    (2,2);

SELECT * FROM T1;

SELECT 
	a,
	b,
	COUNT(*) records_count
FROM t1
GROUP BY a,b
HAVING COUNT(*) < 2;

SELECT 
	a,
	b,
	COUNT(*) records_count
FROM t1
GROUP BY a,b
HAVING COUNT(*) > 1;

SELECT 
	a,
	b,
	COUNT(*) records_count
FROM t1
GROUP BY a,b
HAVING COUNT(*) > 1;

CREATE VIEW product_catalog
AS
SELECT 
	p.category_id,
	c.category_name,
	p.product_id,
	p.product_name,
	p.model_year,
	p.list_price,
	s.quantity,
	b.brand_id,
	b.brand_name
FROM 
	[production].[products] p
	INNER JOIN [production].[categories] c
	on p.category_id = c.category_id
	JOIN [production].[brands] b
	on p.brand_id = b.brand_id
	JOIN [production].[stocks] s
	on p.product_id = s.product_id;

select * from [dbo].[product_catalog];

select * from sys.all_views;

select name from sys.all_views;

select * from sys.objects where type = 'V';

--get ddl
SELECT * from sys.sql_modules;