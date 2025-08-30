select * from pizza_sales;
-- total revenue
select sum(total_price) as total_revenue from pizza_sales;


-- average price per order
select sum(total_price)/count(distinct order_id)as average_price_perorder from pizza_sales;
-- total pizzas sold
select sum(quantity) as total_pizzas_sold from pizza_sales;

-- toal orders
select count(distinct order_id)as total_orders from pizza_sales;

-- number of pizzas per order
select cast(cast(sum(quantity) as decimal(10,2))/cast(count(distinct order_id) as decimal(10,2)) as decimal(10,2))as no_pizzas_per_order from pizza_sales;


-- total orders by day
select datename(dw,order_date)as order_day,count(distinct order_id)as total_orders
from pizza_sales
group by datename(dw,order_date)



-- total orders by month
select datename(month,order_date) as order_month,count(distinct order_id)as total_orders
from pizza_sales
group by datename(month,order_date)
order by total_orders desc;


-- revenue percentage by pizza category
select pizza_category,sum(total_price)as total_sales ,sum(total_price)*100/(select sum(total_price) from pizza_sales where month(order_date)=1) as pct
from pizza_sales
where month(order_date)=1
group by pizza_category;


-- percentage of saless by pizza size
select pizza_size,cast(sum(total_price)as decimal(10,2))as total_sales ,cast(sum(total_price)*100/(select sum(total_price) from pizza_sales where datepart(quarter,order_date)=1 )as decimal(10,2) )as pct
from pizza_sales
where datepart(quarter,order_date)=1
group by pizza_size
order by pct desc;

-- total best sellers by revenue ,total quantity and total revenue


select top 5 pizza_name,sum(total_price) as revenue from pizza_sales
group by pizza_name
order by revenue desc;

-- top 5 pizzas regarding by quantity
select top 5 pizza_name,sum(quantity) as totalquantity from pizza_sales
where month(order_date)=8
group by pizza_name
order by totalquantity desc;

-- top 5 pizzas by orders
select top 5 pizza_name,count(distinct order_id) as totalorders from pizza_sales
group by pizza_name
order by totalorders desc;



