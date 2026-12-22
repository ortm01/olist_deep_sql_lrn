select * from orders limit 5;
select * from customers limit 5;
select * from order_items limit 5;
select * from order_payments limit 5;
select * from order_reviews limit 5;
select * from products limit 5;
select * from sellers limit 5;
select * from geolocation limit 5;
select * from product_category_name_translation limit 5;

select order_id, count(order_item_id) as items_count, count(distinct product_id) as products_count,
count(distinct seller_id) as seller_count,
min(price) as min_price, max(price) as max_price,
sum(price) as total,
sum(freight_value) as total_dostavka
from order_items
group by order_id
order by items_count desc
limit 10;


select count(o.order_id), count(oi.order_id), o.order_status from orders o
left join order_items oi on o.order_id = oi.order_id
where oi.order_id is null
group by o.order_status
order by 1 desc;


select count(order_item_id) as items_count, count(distinct product_id) as products_count,
count(distinct seller_id) as seller_count,
min(price) as min_price, max(price) as max_price,
sum(price) as total
from order_items
where order_id = '8272b63d03f5f79c56e9e4120aec44ef'

