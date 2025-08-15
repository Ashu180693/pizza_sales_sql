---Identify the most common pizza size ordered
  
  
Select TOP 1 * from (SELECT pizzas.Size, 
count(order_details.quantity) as Pizza_Quantity,
round(sum(pizzas.price),1) as Total_Sales
from pizzas
JOIN
order_details ON pizzas.pizza_id = order_details.pizza_id
group by pizzas.size) a
order by pizza_quantity DESC
    
 
