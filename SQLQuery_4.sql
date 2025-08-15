----identify the highest prized data

 Select TOP 1 * from (select pizza_types.name as Pizza_name ,(pizzas.price) as Pizza_Price
 FROM
 pizza_types JOIN pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
 ) as a
 order by  Pizza_Price DESC
 
 
 

