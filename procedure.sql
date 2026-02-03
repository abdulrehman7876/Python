CREATE PROCEDURE sp_products(@min_price AS DECIMAL)
--AS
--BEGIN
--	SELECT
--		product_name,
--		list_price
--	FROM
--		production.products
--	WHERE
--		list_price > @min_price
--	ORDER BY
--		product_name;
--end;

CREATE PROCEDURE sp_products(
	@min_price AS DECIMAL
	,@max_price AS DECIMAL
)
AS
BEGIN
	SELECT
		product_name,
		list_price
	FROM
		production.products
	WHERE
		list_price between @min_price AND @max_price
	ORDER BY
		product_name;
end;

EXEC sp_products 1000.00,5000.00 ;





ALTER PROCEDURE sp_products(
	@min_price AS DECIMAL
	,@max_price AS DECIMAL
)
AS
BEGIN
	DECLARE @product_name AS VARCHAR(255);
	SET @product_name = 'Electra Townie Ballon 7i EQ - 2018';
SELECT @product_name
	SELECT
		product_name,
		list_price
	FROM
		production.products
	WHERE
		list_price between @min_price AND @max_price
		AND product_name = @product_name
	ORDER BY
		product_name;
end;

ALTER PROCEDURE sp_products(
	@min_price AS DECIMAL
	,@max_price AS DECIMAL
)
AS
BEGIN
	DECLARE @product_name AS VARCHAR(255);
	SET @product_name = 'Electra Townie Commute Go! - 2018';

	DECLARE @model_year AS smallInt;
	SET @model_year = '2018';
	SELECT
		product_name,
		list_price
	FROM
		production.products
	WHERE
		list_price between @min_price AND @max_price
		AND product_name = @product_name
		AND model_year = @model_year
	ORDER BY
		product_name;
end;

EXEC sp_products 1000.00, 5000.00;

ALTER PROCEDURE sp_products(@state_count as SMALLINT OUTPUT)
AS
BEGIN
	DECLARE @state_name as varchar(5);
	SET @state_name = 'NY';
	SELECT
		first_name + last_name as full_name,
		city
	FROM
		sales.customers
	WHERE
		state = @state_name
	ORDER BY first_name + last_name

	SELECT @state_count = @@ROWCOUNT;
END;

DECLARE @count as SMALLINT
EXEC sp_products @state_count = @count OUTPUT
SELECT @count as coustomer_count; 


ALTER PROCEDURE sp_products(
	@min_price AS DECIMAL
	,@max_price AS DECIMAL
)
AS
BEGIN
	SELECT
		product_name,
		list_price
	FROM
		production.products
	WHERE
		list_price between @min_price AND @max_price
	ORDER BY
		product_name;

	DECLARE @count as SMALLINT= @@ROWCOUNT;

	IF @@ROWCOUNT = 156
	BEGIN
		PRINT 'Count as Expected'
	END
	ELSE
	BEGIN
		PRINT 'COUNT as not expected'
	END
	
end;

EXEC sp_products 1000.00, 5000.00;

DECLARE @counter INT = 1;

WHILE @counter <= 5
BEGIN
    PRINT @counter;
    SET @counter = @counter + 1;
END


ALTER PROCEDURE sp_products(
	@min_price AS DECIMAL
	,@max_price AS DECIMAL
)
AS
BEGIN
	SELECT
		product_name,
		list_price
	FROM
		production.products
	WHERE
		list_price between @min_price AND @max_price
	ORDER BY
		product_name;

	DECLARE @count as SMALLINT= @@ROWCOUNT;

WHILE @count <= 156
BEGIN
    PRINT @count;
	break;
END
	PRINT 'CHLA JA'
end;

EXEC sp_products 1000.00, 5000.00;
