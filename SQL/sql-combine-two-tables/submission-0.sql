-- Write your query below

Select P.first_name, P.last_name, A.city, A.state
from person P
Left Join address A 
on P.person_id = A.person_id
