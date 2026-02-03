select * from customer;
select * from SalesOrder;

--Q1
SELECT TOP 5
    c.CustomerID,
    c.Name AS CustomerName,
    SUM(so.TotalAmount) AS TotalSpent
FROM salesorder so
INNER JOIN customer c
    ON so.CustomerID = c.CustomerID
GROUP BY
    c.CustomerID,
    c.Name
ORDER BY
    TotalSpent DESC;

select * from PurchaseOrder;
--Q2
select 	
	s.SupplierID,
	s.Name,
	count(pod.ProductId) as product_Sum
	from PurchaseOrderDetail pod
inner join PurchaseOrder po on pod.OrderID = po.OrderID
inner join Supplier s
on po.SupplierID = s.SupplierID
where po.Status = 'Delivered'
group by
	s.SupplierID,
	s.Name
HAVING COUNT(pod.ProductID) > 10;


select * from Product;
select * from Returns;
--Q3
select 
	p.ProductID,
	p.Name,
	sum(sd.quantity) as TotalQ
from Product p
LEFT join ReturnDetail rd
on p.ProductID = rd.ProductID
Join SalesOrderDetail sd
on p.ProductID = sd.ProductID
where rd.ReturnID IS NULL
Group By
	p.ProductID,
	p.Name;
