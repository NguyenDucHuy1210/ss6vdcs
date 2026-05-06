-- Tổng số đơn dùng COUNT(*) Số đơn bị hủy không thể dùng COUNT(*) trực tiếp phải dùng CASE WHEN để lọc bên trong hàm tổng hợp

SELECT user_id
FROM orders
GROUP BY user_id
HAVING 
    COUNT(*) >= 10
    AND SUM(CASE 
                WHEN status = 'CANCELLED' THEN 1 
                ELSE 0 
            END) > 5;