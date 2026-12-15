create database SUBQUERY;

USE SUBQUERY;

SELECT * FROM customer;
SELECT * FROM orders;

#########################################

# Level 1 – Beginner: Basic subqueries (1–15)
# Focus: WHERE, IN, =, comparison operators.
# 1. Display customers whose age is greater than the average age of all customers.
	SELECT *
    FROM CUSTOMER AS C1
		WHERE C1.AGE > 
	(SELECT AVG(age) FROM CUSTOMER AS C2);

# 2. Display customers who belong to the same city as Rahul.
	SELECT * FROM CUSTOMER AS C1 
		WHERE C1.CITY = 
			(SELECT C2.CITY FROM CUSTOMER C2 WHERE C2.CUSTOMER_NAME = 'RAHUL' );
# 3. Display customers who placed at least one order.
		SELECT *
		FROM CUSTOMER C
            WHERE EXISTS 
		(SELECT * FROM  ORDERS O 
			WHERE O.CUSTOMER_ID = C.CUSTOMER_ID);
            
		SELECT *
        FROM CUSTOMER C 
			WHERE (SELECT COUNT(*) FROM  ORDERS O 
			WHERE O.CUSTOMER_ID = C.CUSTOMER_ID) > 1;
# 4. Display customers who have never placed an order.
		SELECT *
        FROM CUSTOMER C WHERE
        (SELECT COUNT(*) FROM ORDERS O WHERE C.CUSTOMER_ID = O.CUSTOMER_ID) = 0;
        
        SELECT * FROM CUSTOMER C WHERE NOT EXISTS
        (SELECT 1 FROM ORDERS O WHERE C.CUSTOMER_ID = O.CUSTOMER_ID);
# 5. Find orders whose amount is greater than the average order amount.
		SELECT *
        FROM ORDERS O WHERE O.AMOUNT >
        (SELECT AVG(amount) FROM ORDERS);
	
# 6. Display customers who have Gold membership.
		SELECT *
        FROM CUSTOMER WHERE MEMBERSHIP = 'GOLD';

# 7. Display customers who purchased a Laptop.
	SELECT * 
    FROM CUSTOMER AS C 
    WHERE C.CUSTOMER_ID  IN 
    (SELECT O.CUSTOMER_ID FROM ORDERS O WHERE O.product_name = 'LAPTOP');
# 8. Display customers who placed orders with an amount greater than the order amount of order ID 103.
	
    SELECT * 
    FROM CUSTOMER C WHERE C.CUSTOMER_ID IN 
    (SELECT O1.CUSTOMER_ID FROM ORDERS O1 WHERE O1.AMOUNT > 
    (SELECT AMOUNT FROM ORDERS O2 WHERE O2.ORDER_ID = 103));
# 9. Find customers whose age is greater than Priya's age.
		select * from customer where age >
		(select age from customer where customer_name ='priya');
# 10. Display customers who live in cities where Rahul and Sneha do not live.
		select * from customer  where city not in 
        (select city from customer where customer_name in ('Rahul','Sneha')) ;
# 11. Find orders having the maximum order amount.
		select * from orders where amount = 
		(select max(amount)from orders );
# 12. Display customers who placed a Completed order.
		select * from customer where customer_id in 
        (select customer_id from orders where status = 'completed');
# 13. Find customers who placed an order worth more than ₹50,000.
		SELECT* FROM CUSTOMER WHERE CUSTOMER_ID IN
        (SELECT CUSTOMER_ID FROM ORDERS O WHERE AMOUNT >50000);
# 14. Display customers whose age is less than the maximum age.
		SELECT * FROM CUSTOMER WHERE AGE < (SELECT MAX(AGE) FROM CUSTOMER);
# 15. Find customers who placed orders for products purchased by Rahul.
	SELECT * FROM CUSTOMER WHERE CUSTOMER_ID IN
    (SELECT CUSTOMER_ID FROM ORDERS WHERE PRODUCT_NAME IN
    (SELECT PRODUCT_NAME FROM ORDERS O WHERE  CUSTOMER_ID = 
    (SELECT CUSTOMER_ID FROM CUSTOMER WHERE CUSTOMER_NAME ='RAHUL' )));
-- --------------------------------------------------------------------------------------------------------
# Level 2 – Intermediate: Multiple-row subqueries (16–30)
# Focus: IN, NOT IN, ANY, ALL.
# 16. Display customers who live in cities where customers with Gold membership live.
	select * from customer where city in
    (select city from customer where membership = 'gold');

# 17. Find customers who have placed orders with amounts greater than any order placed by Rahul.
		select * from customer c where customer_id in
		(select customer_id from orders where amount > any(
		select amount from orders where  customer_id in 
        (select customer_id from customer where customer_name = 'Rahul')));
	
# 18. Find customers who have placed orders with amounts greater than all orders placed by Rahul.
		select * from customer c where customer_id in
		(select customer_id from orders where amount > all(
		select amount from orders where  customer_id in 
        (select customer_id from customer where customer_name = 'Rahul')));
# 19. Display orders whose amount is less than any Laptop order.
		select * from orders where amount < any (select amount from orders where product_name = 'laptop');
        select * from orders where amount < all (select amount from orders where product_name = 'laptop');
# 20. Display orders whose amount is greater than all Mobile orders.
		select * from orders where amount > all (select amount from orders where product_name = 'mobile' );
        select * from orders o1 where not exists (select 1 from orders o2 where product_name = 'mobile' and o1.amount <= o2.amount);
        # any
        select * from orders o1 where exists  (select 1 from orders o2 where product_name = 'mobile' and o1.amount > o2.amount);
        
# 21. Find customers who purchased the same products as customer ID 3.
		select * from customer WHERE customer_id in
        (select customer_id from orders where product_name in 
        (select product_name from orders where customer_id = 3));
        
# 22. Find customers who have not purchased any product purchased by Rahul.
		select * from customer where customer_id in
        (select customer_id from orders where not exists
       ( select product_name from orders where customer_id = 
        (select customer_id from customer where customer_name  = 'rahul') ));
	
    
# 23. Display customers who belong to cities where at least one customer is older than 30.
		select * from customer where city in 
        (select city from customer where age > 30 GROUP BY city );
	
# 24. Find orders whose amount is greater than the average amount of orders placed by Gold members.
	select * from orders where amount >
    (select avg(amount) from orders where customer_id in 
	(select customer_id from customer where membership ='gold'));
# 25. Find customers who placed orders in the same month as Rahul.
		select * from customer where customer_id in 
        (select customer_id from orders where month(order_id) in 
		(select month(order_date) from orders where customer_id =
        (select customer_id from customer where customer_name ='rahul')));
# 26. Display customers whose age is greater than any customer from Chennai.
# 27. Display customers whose age is greater than all customers from Mumbai.
# 28. Find products purchased by customers who belong to Hyderabad.
# 29. Display customers who have placed orders with amounts equal to any Laptop order.
# 30. Find customers who have never purchased a Laptop.
# Level 3 – Intermediate to Advanced: Aggregate subqueries (31–45)
# Focus: GROUP BY, HAVING, nested subqueries.
# 31. Find customers whose total order amount is greater than the average total order amount per customer.
# 32. Find the customer who spent the maximum total amount.
# 33. Display customers who placed more orders than the average number of orders per customer.
# 34. Find the city having the highest number of customers.
# 35. Find customers whose total spending is greater than ₹50,000.
# 36. Find customers whose average order amount is greater than the overall average order amount.
# 37. Display the second-highest order amount using a subquery.
# 38. Find the third-highest distinct order amount using a subquery.
# 39. Find customers who placed the maximum number of orders.
# 40. Find customers whose total spending is greater than Rahul's total spending.
# 41. Display the product having the highest total sales amount.
# 42. Find customers who purchased more than one different product.
# 43. Find cities whose average customer age is greater than the overall average customer age.
# 44. Find customers whose minimum order amount is greater than the average order amount.
# 45. Find the customer who placed the most expensive order.
# Level 4 – Advanced: Correlated subqueries (46–65)
# Focus: Understanding how the inner query depends on the outer query.
# 46. Display customers who have placed at least one order using a correlated subquery.
# 47. Display customers who have never placed an order using a correlated subquery.
# 48. Find customers whose order amount is greater than the average order amount of their own orders.
# 49. Find customers who placed more orders than the average number of orders placed by customers.
# 50. Find the highest-value order placed by each customer.
# 51. Find customers whose spending is greater than the average spending of customers in their city.
# 52. Find orders that have the maximum amount for their respective products.
# 53. Display customers who purchased every product purchased by Rahul.
# 54. Find customers who placed orders on dates later than all orders placed by Rahul.
# 55. Find customers whose total order amount is greater than every customer's total order amount in Chennai.
# 56. Find customers who have at least two orders.
# 57. Find customers who have exactly one order.
# 58. Find customers who placed orders for all products purchased by customer ID 3.
# 59. Find customers whose latest order is in April 2024.
# 60. Find the most recent order for each customer.
# 61. Find customers who have placed orders in every month in which Rahul placed an order.
# 62. Find customers who have purchased products that nobody else purchased.
# 63. Find products purchased by customers from more than one city.
# 64. Find customers whose every order has a Completed status.
# 65. Find customers who have both Pending and Completed orders.
# Level 5 – Expert: Nested and complex subqueries (66–85)
# 66. Find the customer who has the second-highest total spending.
# 67. Find the city with the highest average order amount.
# 68. Find customers whose total spending is greater than the average spending of all customers who have placed orders.
# 69. Find the product with the second-highest total sales.
# 70. Find customers who purchased all three highest-priced products.
# 71. Find customers whose total order amount is greater than the total order amount of at least three other customers.
# 72. Find customers who placed orders for products whose average selling price is greater than the overall average selling price.
# 73. Find customers who have purchased every product available in the orders table.
# 74. Find customers who placed orders only for products purchased by Rahul.
# 75. Find customers whose order count is equal to the maximum order count.
# 76. Find the second most active customer based on the number of orders.
# 77. Find customers who purchased products in at least two different months.
# 78. Find customers who have never placed a Pending order.
# 79. Find customers who placed orders in the same month as the highest-value order.
# 80. Find the customer who has the highest average order amount.
# 81. Find customers whose spending is higher than the spending of customers in every other city.
# 82. Find the most frequently ordered product.
# 83. Find customers who purchased products with a total amount greater than the total sales of any other product.
# 84. Find customers whose first order amount is greater than their last order amount.
# 85. Find customers whose total spending is within the top 20% of customers.
# Level 6 – Interview Challenge: Tricky subqueries (86–100)
# 86. Find customers who have placed orders for every product purchased by at least one Gold member.
# 87. Find customers who have purchased all products purchased by customers from Hyderabad.
# 88. Find products that have never been purchased by customers from Bangalore.
# 89. Find customers who have placed orders with amounts greater than the average amount of orders placed on the same date.
# 90. Find customers who placed an order with the second-highest amount among their own orders.
# 91. Find customers whose total spending is greater than the total spending of customers from every other city.
# 92. Find the city whose customers have the highest combined spending.
# 93. Find customers who have purchased products purchased by exactly two other customers.
# 94. Find customers whose every order amount is greater than ₹10,000.
# 95. Find customers who have purchased at least one product that has never been purchased by a Gold member.
# 96. Find customers who have purchased the same set of products as Rahul.
# 97. Find customers who have placed orders in all months in which any customer placed an order.
# 98. Find the customer who has the highest number of Completed orders.
# 99. Find products whose total sales are greater than the average total sales per product.
# 100. Find customers who have purchased products in every city where a Gold member has placed an order.





# CREATE TABLE customer (
#     customer_id INT PRIMARY KEY,
#     customer_name VARCHAR(50),
#     city VARCHAR(50),
#     age INT,
#     membership VARCHAR(20)
# );

# CREATE TABLE orders (
#     order_id INT PRIMARY KEY,
#     customer_id INT,
#     product_name VARCHAR(50),
#     amount DECIMAL(10,2),
#     order_date DATE,
#     status VARCHAR(20),
#     FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
# );

# INSERT INTO customer VALUES
# (1, 'Rahul', 'Hyderabad', 25, 'Gold'),
# (2, 'Priya', 'Bangalore', 30, 'Silver'),
# (3, 'Arjun', 'Hyderabad', 22, 'Gold'),
# (4, 'Sneha', 'Chennai', 28, 'Bronze'),
# (5, 'Kiran', 'Mumbai', 35, 'Silver'),
# (6, 'Anjali', 'Bangalore', 24, 'Gold'),
# (7, 'Vikram', 'Chennai', 40, 'Bronze'),
# (8, 'Divya', 'Mumbai', 27, 'Gold'),
# (9, 'Manoj', 'Hyderabad', 32, 'Silver'),
# (10, 'Pooja', 'Pune', 26, 'Bronze');

# INSERT INTO orders VALUES
# (101, 1, 'Laptop', 65000, '2024-01-10', 'Completed'),
# (102, 1, 'Mouse', 1200, '2024-02-15', 'Completed'),
# (103, 2, 'Mobile', 30000, '2024-01-20', 'Completed'),
# (104, 2, 'Headphones', 2500, '2024-03-05', 'Pending'),
# (105, 3, 'Laptop', 72000, '2024-02-10', 'Completed'),
# (106, 3, 'Keyboard', 3000, '2024-03-12', 'Completed'),
# (107, 4, 'Mobile', 25000, '2024-01-25', 'Cancelled'),
# (108, 5, 'Laptop', 80000, '2024-02-18', 'Completed'),
# (109, 5, 'Monitor', 15000, '2024-03-20', 'Completed'),
# (110, 6, 'Tablet', 22000, '2024-02-22', 'Pending'),
# (111, 7, 'Mobile', 28000, '2024-03-01', 'Completed'),
# (112, 8, 'Laptop', 90000, '2024-01-30', 'Completed'),
# (113, 8, 'Mouse', 1500, '2024-03-15', 'Completed'),
# (114, 9, 'Monitor', 18000, '2024-02-25', 'Completed'),
# (115, 10, 'Keyboard', 3500, '2024-03-25', 'Pending'),
# (116, 1, 'Monitor', 20000, '2024-04-01', 'Completed'),
# (117, 3, 'Mobile', 35000, '2024-04-05', 'Completed'),
# (118, 6, 'Laptop', 68000, '2024-04-10', 'Completed');