-- Identify the most common pizza size ordered.

select pizzas.size, count(order_details.order_details_id)
from order_details
join pizzas
on pizzas.pizza_id = order_details.pizza_id
group by pizzas.size order by count(order_details.order_details_id) desc limit 1;