-- PHÂN TÍCH LỖI: vì điều kiện SUM(total_price) > 0 đang nằm trong where, trong my sql thì SUM(total_price) > 0 không được nằm trong where mà phải nằm trong having
select city, sum(total_price) as revenue
from bookings
where status = 'COMPLETED' 
group by city
having SUM(total_price) > 0;