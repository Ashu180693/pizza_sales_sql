-----Join necessary tables to find the total quantity of each pizza category 

select 
pizza_types.category as pizza_category,
sum(order_details.quantity) as total_quantity_sold
from order_details
JOIN
pizzas on order_details.pizza_id = pizzas.pizza_id
join
pizza_types on pizzas.pizza_type_id = pizza_types.pizza_type_id
group by pizza_types.category
order by total_quantity_sold DESC