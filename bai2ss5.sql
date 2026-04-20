-- Nguyên nhân:
-- Mỗi lần khách hàng tải lại app (refresh), danh sách 5 quán này lại hiển thị ngẫu nhiên các quán từ tít năm ngoái, 
-- không cố định và không phải là quán mới nhất bởi vì thiếu mất điều kiện ORDER BY để lấy ra điều kiện các quán 
-- được thêm mới nhất và DESC để sắp xếp thời gian tạo các quán và LIMIT để lấy ra 5 dòng đầu tiên (5 quán mới nhất)

CREATE TABLE Restaurants (
    restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_name VARCHAR(100) NOT NULL,
    created_at DATETIME NOT NULL
);

INSERT INTO Restaurants (restaurant_name, created_at) VALUES
('Nhà hàng Ngon', '2024-01-10 09:00:00'),
('Hải sản Hàng Dương', '2024-02-05 10:30:00'),
('Vietnam House', '2024-03-12 18:15:00'),
('Mandarine Restaurant', '2024-04-01 11:00:00'),
('Pizza 4Ps', '2024-05-20 12:45:00'),
('Cơm Tấm Cali', '2024-06-10 08:20:00'),
('Lẩu Haidilao', '2024-07-15 19:00:00'),
('Bún Bò Huế Đông Ba', '2024-08-01 07:30:00'),
('Quán Cơm Văn Phòng', '2024-09-10 13:10:00'),
('Phở 24', '2024-10-05 06:45:00'),
('Cục Gạch Quán', '2024-11-01 17:00:00'),
('Nhà hàng Việt Phố', '2024-11-20 18:30:00'),
('Cơm Niêu Sài Gòn', '2024-12-01 11:15:00'),
('Nhà hàng Quê Nhà', '2024-12-10 12:00:00'),
('Bánh Xèo 46A', '2025-01-05 14:40:00'),
('Bún Riêu Cô Ba', '2025-01-20 09:10:00'),
('Quán Ăn Bình Dân', '2025-02-01 10:00:00'),
('Quán Lẩu Sinh Viên', '2025-02-15 16:25:00'),
('Quán Ăn Vỉa Hè', '2025-03-01 20:00:00'),
('Quán Cơm Giá Rẻ', '2025-03-10 21:30:00');

-- Câu lệnh truy vấn 5 nhà hàng mới thêm gần đây
SELECT restaurant_name, created_at
FROM Restaurants
ORDER BY created_at DESC
LIMIT 5;