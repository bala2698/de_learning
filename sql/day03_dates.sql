# 1 Show order_id, order_date and the weekday name of each order.

select order_id,order_date,dayname(order_date) from orders;

# 2 Show a delivery date of order date + 5 days.

select order_id,order_date,date_add(order_date,interval 5 day) as delivery_date from orders;

# 3 Days from each order until 31 Dec 2026.
select order_id,order_date,datediff('2026-12-31',order_date ) as daydiff from orders;

# 4 Orders placed on a weekend.

select order_id,order_date, dayname(order_date) as "day"from orders
where dayofweek(order_date) in (1,7);

# 5 Show order_date as 01-Dec-2026.

select order_id,order_date,date_format(order_date,'%d-%b-%Y' ) as "day" from orders;

# 6 Orders from the 10 days up to 16 Dec 2026

select * from orders
where order_date >= date_sub('2026-12-16', interval 10 day);

#7 Orders placed in the first 5 days of December (use DAY()).

SELECT * FROM orders WHERE DAY(order_date) <= 5;

#interview For each city, find the first order date, the last order date, and the number of days between them. Show the longest gap first.
select min(order_date),max(order_date),datediff(max(order_date),min(order_date)) as daysbetween,city from orders
group by city
ORDER BY daysbetween DESC;