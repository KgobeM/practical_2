---List all orders along with the customer name and product name---
SELECT*
FROM orders.orders_large.orders_1 AS A
INNER JOIN customers.customers_large.customers_1 AS B 
ON A.customerid = A.customerid;

----Which customers have placed at least one order---
SELECT DISTINCT*
FROM orders.orders_large.orders_1 AS A 
INNER JOIN customers.customers_large.customers_1 AS B
ON A.orderid = A.orderid;

---List all customers and any orders they might have placed. Include customers who have not placed any orders---
SELECT *
FROM customers.customers_large.customers_1 AS A
LEFT JOIN orders.orders_large.orders_1 AS B 
ON A.customerid = B.customerid;

-----List all products and how many times each was ordered (if any)----

SELECT * 
FROM products.products_large.products_1 AS A
LEFT JOIN orders.orders_large.orders_1 AS B
ON A.productid = B.productid;

----Find all orders along with product details, including any products that might not have been ordered----

SELECT * 
FROM orders.orders_large.orders_1 AS A
RIGHT JOIN products.products_large.products_1 AS B
ON A.productid = B.productid;

-----Which customers have made orders, and include customers even if they have never placed an order----

SELECT *
FROM customers.customers_large.customers_1 AS A
RIGHT JOIN orders.orders_large.orders_1 AS B
ON A.customerid = B.orderid;

----List all customers and orders, showing NULLs where customers have not ordered or where orders have no customer info---

SELECT * 
FROM customers.customers_large.customers_1 AS A
FULL JOIN orders.orders_large.orders_1 AS B
ON A.customerid =B.customerid;  
WHERE B.customerid IS NULL;

----List all products and orders, showing NULLs where products were never ordered or orders are missing product info---

SELECT *
FROM products.products_large.products_1 AS A
FULL JOIN orders.orders_large.orders_1 AS B
ON A.productid = B.productid;
WHERE B.productid IS NULL;
