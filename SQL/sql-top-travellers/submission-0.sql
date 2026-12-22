-- Write your query below

Select U.name, COALESCE(SUM(R.distance), 0) as travelled_distance
from users U
left join rides R
    on U.id = R.user_id
group by U.id, U.name

order by travelled_distance DESC, U.name ASC;