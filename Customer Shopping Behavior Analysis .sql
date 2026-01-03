-- select gender, sum(purchase_amount) as revenue
-- from customer_behavior
-- group by gender

-- select customer_id,purchase_amount
-- from customer_behavior
-- where discount_applied = 'Yes' and purchase_amount >= (
-- 	select avg(purchase_amount)
-- 	from customer_behavior
-- )
-- limit 10

-- select item_purchased, ROUND(avg(review_rating::numeric),2) as "Average_Product_Rating"
-- from customer_behavior
-- group by item_purchased
-- order by avg(review_rating) desc
-- limit 5

-- select round(avg(purchase_amount),2) as "Avg purchase amount",shipping_type
-- from customer_behavior 
-- where shipping_type in ('Standard','Express')
-- group by shipping_type

-- select count(customer_id) as Total_customer ,sum(purchase_amount) as Total_Revenue, round(avg(purchase_amount),2) as Average_spend, subscription_status
-- from customer_behavior
-- group by subscription_status
-- order  by Total_Revenue, Average_spend desc

-- select item_purchased, round(100 *sum(case WHEN discount_applied = 'Yes' THEN 1 ELSE 0 END) /count(*),2) as discount_rate
-- FROM customer_behavior
-- group by item_purchased
-- order by discount_rate DESC
-- limit 5

-- with customer_type as (
-- select customer_id,previous_purchases,case 
-- when previous_purchases = 1 then 'New'
-- when previous_purchases between 2 and 10 then 'Returning'
-- else 'Loyal'
-- end as customer_segment
-- from customer_behavior
-- )
-- select customer_segment,count(*) as "number of Customer"
-- from customer_type
-- group by customer_segment

--  with item_count as (
-- select category, count(customer_id) as total_orders,
-- row_number() over (partition by category 
-- order by count(customer_id) desc) as item_rank
-- from customer_behavior
-- group by category,item_purchased
--  )
-- select category,item_rank,total_orders
-- from item_count
-- where item_rank <= 3

-- select subscription_status,
-- count(customer_id) as total_orders
-- from customer_behavior 
-- where previous_purchases > 5
-- group by subscription_status

-- select age_group, count(customer_id) as total_customer, sum(purchase_amount) as revenue 
-- from customer_behavior
-- group by age_group 
-- order by age_group desc;