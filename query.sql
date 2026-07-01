select * from customer

select gender, sum(purchase_amount) as revenue
from customer 
group by gender 

select customer_id, purchase_amount 
from customer
where discount_applied ='Yes' and purchase_amount >= (select avg(purchase_amount) from customer)

select item_purchased, round(avg(review_rating::numeric), 2) as avg_rating
from customer
group by item_purchased
order by avg_rating desc limit(5)

select shipping_type, round(avg(purchase_amount),2) as revenue
from customer
where shipping_type in ('Standard', 'Express')
group by shipping_type

select subscription_status,
count(customer_id) as customer_count,
round(avg(purchase_amount),2)as avg_revenue,
sum(purchase_amount) as total_revenue
from customer
group by subscription_status

select item_purchased,
round(100 * sum(case when Discount_applied='Yes' then 1 else 0 end)/count(*),2) as discount
from customer
group by item_purchased
order by discount desc limit 5


with T as (
select category,
case
	when previous_purchases = 1 then 'new'
	when previous_purchases  between 2 AND 10 then 'returning'
	else 'loyal'
	end as behavior_of_customer
from customer) 

select behavior_of_customer , count (behavior_of_customer)
from T 
group by behavior_of_customer


with t as 
	(select category,item_purchased , 
	count(customer_id) as customer_order,
	row_number() over(partition by category order by count(customer_id) desc ) as rank_table
	from customer
	group by category,item_purchased) 

select * 
from t
where rank_table <=3 

select subscription_status, count(customer_id ) as count_customer
from customer
where previous_purchases > 5 
group by subscription_status

select age_group , sum(purchase_amount) as revenue
from customer
group by age_group
order by revenue desc
