-- Giải pháp 1 --
UPDATE ORDERS
SET IsDeleted = 1
WHERE Status = 'Canceled';


-- Giải pháp 2 --
SELECT * 
FROM ORDERS
WHERE Status = 'Completed' AND IsDeleted = 0;

Kết luận
Hard Delete: nhanh nhưng mất lịch sử.
Soft Delete: giữ lịch sử, an toàn cho kế toán, chỉ cần thêm điều kiện lọc.
Trong thực tế, hầu hết hệ thống thương mại điện tử chọn Soft Delete để cân bằng giữa hiệu năng và tuân thủ nghiệp vụ.
