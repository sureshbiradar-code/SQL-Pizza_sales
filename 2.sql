-- Calculate the total revenue generated from pizza sales.

SELECT round(sum(order_details.quantity * pizzas.price),2) as total_sales -- order quantity and prices multiplication
from order_details
join pizzas
on order_details.pizza_id = pizzas.pizza_id; -- pizza id is common on both the table
