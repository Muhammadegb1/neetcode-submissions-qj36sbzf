-- Write your query below
-- Select name
-- from customers
-- where id not in (Select customer_id from orders)
Select c.name
from customers c
Left join orders o
    on c.id = o.customer_id
where o.customer_id is null
