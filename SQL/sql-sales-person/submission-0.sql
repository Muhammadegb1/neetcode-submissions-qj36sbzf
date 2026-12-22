-- Write your query below

SELECT S.name
from sales_person S
where S.sales_id not in (
    SELECT O.sales_id
    from  orders O
    join company C 
        on O.com_id = C.com_id 
    where C.name = 'CRIMSON'
)