-- use grit;


with sale_by_cust as(
select customerid,
sum(sales) as total
from sales
where dt between '2021-07-01' and '2021-07-01'
group by customerid),

ranking as(
select customerid, total,
percent_rank(order by total desc) as ranking
from sale_by_cust)

select
customerid, total
from ranking
where ranking >=0.25;