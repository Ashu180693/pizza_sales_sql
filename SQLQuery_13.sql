-----Analyze the cumulitive revenue generated over time

select date,
sum(datewiserevenue) over (order by date) as cum_revenue
FROM
    (select orders.date, sum (order_details.quantity * pizzas.price) as datewiserevenue from 
order_details
join pizzas on order_details.pizza_id = pizzas.pizza_id
join orders on orders.order_id = order_details.order_id 
group by orders.[date]
) as revenue