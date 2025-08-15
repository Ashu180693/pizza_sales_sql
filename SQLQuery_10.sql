----Group the orders by date and calculate the average no.of pizzas order per day

select avg(total_pizza_ordered) as avg_pizza_ordered_per_day 
from 
(select orders.date, 
sum(order_details.quantity) as total_pizza_ordered, 
count(orders.order_id) as total_orders
from orders
join order_details on orders.order_id = order_details.order_id
group by orders.date) as order_quantity