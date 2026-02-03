ALTER INDEX[ix_parts_id]
on [production].[parts]
DISABLE;

select * from [sales].[orders]
where order_status > 1;

CREATE INDEX order_cliuster
on [sales].[orders] (order_status);

select order_status, order_id from [sales].[orders]
where order_status > 1;

alter index[order_cliuster]
on [sales].[orders]
DISABLE;

select order_status, order_id from [sales].[orders]
where order_status > 1;

alter index[order_cliuster]
on [sales].[orders]
REBUILD;


DROP index[order_cliuster]
on [sales].[orders];

CREATE UNIQUE INDEX ix_cust_email 
ON sales.customers(email);


SELECT    
    customer_id, 
    email
FROM    
    sales.customers
WHERE 
    email = 'aide.franco@msn.com';

SELECT    
	first_name,
	last_name, 
	email
FROM    
	sales.customers
WHERE email = 'aide.franco@msn.com';

Select Year(order_date) from [sales].[orders]
;

Alter table [sales].[orders]
add order_year as Year(order_date);

Select order_id, order_date from [sales].[orders]
where Year(order_date) = 2016;

create index [ix_order_year]
on [sales].[orders] (order_date);