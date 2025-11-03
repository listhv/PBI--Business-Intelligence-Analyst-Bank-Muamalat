select
	o.date as order_date,
	pc.categoryname as category_name,
	p.prodname as product_name,
	p.price as product_price,
	o.quantity as order_qty,
	(o.quantity * p.price) as total_sales,
	c.customeremail as cust_email,
	c.customeremail as cust_city
from orders o
JOIN customers c ON o.customerid = c.customerid
JOIN products p ON o.prodnumber = p.prodnumber
JOIN prodcat pc ON p.category = pc.category
ORDER BY o.date

