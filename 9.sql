-- Group the orders by date and calculate the average number of pizzas ordered per day.

select avg(quantity) from (
select orders.order_date, count(order_details.quantity) as quantity
from orders
join order_details
on order_details.order_id = orders.order_id
group by orders.order_date) as order_quantity;