------Determine the distribution of orders by hour of the day


Select DATEPART(Hour,time) as Hourly, 
count(order_id) as Orders_Per_Hour 
from orders
group by DATEPART(Hour,time)
order by Orders_Per_Hour DESC

