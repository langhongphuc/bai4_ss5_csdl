-- Bài 4
-- Giải pháp 1:
SELECT reason FROM Orders
WHERE reason = 'KHACH_HUY' 
	OR reason = 'QUAN_DONG_CUA' 
	OR reason = 'KHONG_CO_TAI_XE' 
	OR reason = 'BOM_HANG';

-- Giải pháp 2:
SELECT reason FROM Orders
WHERE reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');

-- Bảng so sánh:
-- | Tiêu chí           | OR                  | IN                       |
-- | ------------------ | ------------------- | ------------------------ |
-- | Code sạch          |  Dài                |  Gọn                     |
-- | Mở rộng (20 lý do) |  Rất dài, khó thêm  |  Chỉ cần viết lí do      |
-- | Hiệu năng          |  Kém hơn            |  Tốt hơn                 |
-- Giải pháp 2 tối ưu nhất

-- IF (!reason || reason.length === 0) {
-- 	RETURN [];
-- } ELSE {
-- 	SELECT reason FROM Orders
-- 	WHERE reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');
-- };
-- Nếu không có reason hoặc reason rỗng thì sẽ trả về mảng rỗng, còn nếu có reason thì sẽ thực thi câu lệnh SQL