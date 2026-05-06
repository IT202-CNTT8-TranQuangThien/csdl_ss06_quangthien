-- Việc "nhét" room_name vào SELECT mà không có trong GROUP BY khiến kết quả trở nên mờ ám. Database Engine từ chối thực thi vì nó không thể tự quyết định.
-- câu truy vấn
select hotel_id, room_namem, MIN(price_per_night)
from Rooms
group by hotel_id;