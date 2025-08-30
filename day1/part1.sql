with left as (
    select row_number() over(order by col1) as id
    , col1 
    from day1 
    order by 2 
), 
right as (
    select row_number() over(order by col2) as id
    , col2 
    from day1 
    order by 2 
), 
sums as (
    select l.id, abs((r.col2 - l.col1)) as diff
    from left l 
        join right r on r.id = l.id 
    )
select sum(diff) as res
from sums