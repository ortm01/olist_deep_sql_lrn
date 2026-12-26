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


with cases as (select date_trunc('month', o.order_purchase_timestamp) as dt, sum(case
	when op.payment_type = 'credit_card' then op.payment_value  else 0
end
)as credis_cards_cnt, sum(case
	when op.payment_type = 'voucher' then op.payment_value else 0
end
) as voucher_cnt, sum(case
	when op.payment_type = 'debit_card' then op.payment_value else 0
end
) as debit_card_cnt , sum(case
	when op.payment_type = 'boleto' then op.payment_value else 0
end
) as blt_cnt,  sum(op.payment_value) as total from orders o
join order_payments op on op.order_id = o.order_id
where o.order_purchase_timestamp >= '2017-01-01' and o.order_purchase_timestamp < '2018-01-01'
group by 1
)
select dt, credis_cards_cnt, voucher_cnt, debit_card_cnt, blt_cnt, total from cases
order by dt;


with cte as (select date_trunc('month', o.order_purchase_timestamp) as dt, sum(oi.price) as revenue from orders o
join order_items oi on o.order_id = oi.order_id
where o.order_purchase_timestamp > '2017-01-01' and o.order_purchase_timestamp < '2018-09-01'
group by 1), cte2 as (select dt, revenue, round(avg(revenue) over (order by dt ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), 2)as lags from cte)
select dt, revenue, lags from cte2
order by dt;


with mth as (select date_trunc('month', order_purchase_timestamp) as month, sum(oi.price) as revenue,
count(distinct o.order_id) as order_cnt
from orders o
join order_items oi on o.order_id = oi.order_id
group by 1
order by revenue
)
select sum(order_cnt) as total_order, sum(revenue) as total_revenue from mth;

select sum(price) from order_items;

with cte as (select date_trunc('month', o.order_purchase_timestamp) as dt, sum(oi.price) as revenue from orders o
join order_items oi on o.order_id = oi.order_id
where o.order_purchase_timestamp > '2017-01-01' and o.order_purchase_timestamp < '2018-09-01'
group by 1
), cte2 as (
select dt, revenue, lag(revenue) over(order by dt) as roz_month from cte)
select dt, revenue, revenue - roz_month as prev_revenue, round((revenue - roz_month) / roz_month * 100.0, 2) from cte2;

with cte as (select date_trunc('month', o.order_purchase_timestamp) as dt, sum(oi.price) as revenue from orders o
join order_items oi on o.order_id = oi.order_id
where o.order_purchase_timestamp > '2017-01-01' and o.order_purchase_timestamp < '2018-09-01'
group by 1
)
select sum(revenue) over(partition by extract(year from dt) order by dt), dt from cte;


select order_item_id, product_id, price, row_number() over (order by price desc) from order_items
where order_id = '8272b63d03f5f79c56e9e4120aec44ef';


with nums as (select order_id, order_item_id, product_id, price, row_number() over(partition by order_id order by price desc) as rnk from order_items
)
select count(*), count(distinct order_id) from nums
where rnk = 1;

with row as (select s.seller_id, s.seller_state, sum(oi.price) as sm_price from sellers s
join order_items oi on s.seller_id = oi.seller_id
group by s.seller_state, s.seller_id
), row2 as (select seller_id, seller_state, sm_price, row_number() over (partition by seller_state order by sm_price desc, seller_id) as rw from row)
select seller_id, seller_state, sm_price, rw from row2
where rw <= 3
order by seller_state, rw;

with row as (select s.seller_id, s.seller_state, sum(oi.price) as sm_price from sellers s
join order_items oi on s.seller_id = oi.seller_id
group by s.seller_state, s.seller_id
)
select seller_state, count(distinct seller_id) from row
group by seller_state
order by 2 desc;


with u as (select o.order_status, count(distinct o.order_id) as cnt, count(distinct ors.order_id) as bad
from orders o
left join order_reviews ors on o.order_id = ors.order_id and ors.review_score = 1
group by o.order_status
)
select order_status, cnt, bad, round(100.0 * bad / cnt, 2) as процент from u
order by процент desc;

with expensive_delivery as (select sum(freight_value) as sm_dostavka, sum(price) as sm_price, order_id from order_items
group by order_id
having sum(freight_value) > sum(price)
)
select count(distinct order_id) as expensive_delivery, (select count(distinct order_id) from order_items) as all_cnt,
round(100.0 * count(distinct order_id) / (select count(distinct order_id) from order_items), 3) as shere_pct from expensive_delivery;

with expensive_delivery as (select sum(freight_value) as sm_dostavka, sum(price) as sm_price, order_id from order_items
group by order_id
having sum(freight_value) > sum(price)
), ed2 as (select count(*) as cnt_bad_str from expensive_delivery),
ed3 as (select (select count(*) from order_items) as all_cnt, cnt_bad_str from ed2)
select all_cnt, cnt_bad_str, round(100.0 * cnt_bad_str / all_cnt, 3) as share_pct from ed3;





