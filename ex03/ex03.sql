-- Sử dụng hàm COUNT(*) để đếm mọi dòng dữ liệu thuộc về một user_id (không phân biệt trạng thái).

-- Sử dụng biểu thức rẽ nhánh CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END.

-- Khi kết hợp với hàm SUM(), hệ thống sẽ chỉ cộng giá trị 1 cho những dòng thỏa mãn điều kiện 'CANCELLED' và cộng 0 cho các dòng khác. Kết quả cuối cùng chính là số lượng đơn bị hủy của riêng người dùng đó.
SELECT 
    user_id,
    COUNT(*) AS total_bookings,
    SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) AS cancelled_bookings
FROM 
    Bookings
GROUP BY 
    user_id
HAVING 
    COUNT(*) >= 10 
    AND SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) > 5;