/*
    1. Giải pháp kiến trúc (Scalar Subquery trong SELECT):
       - Scalar Subquery (Truy vấn lồng đơn trị) là dạng truy vấn con được thiết kế để trả về chính xác 1 giá trị duy nhất (1 dòng, 1 cột).
       - Khi đặt subquery tính AVG() trực tiếp vào mệnh đề SELECT, Database sẽ tính ra con số trung bình toàn sàn trước, sau đó "gắn" con số này vào từng dòng dữ liệu của truy vấn chính.
       - Đây là kỹ thuật bypass (vượt mặt) giới hạn của GROUP BY. Mệnh đề FROM của truy vấn chính vẫn quét độc lập để lấy chi tiết từng khóa học (title, price), đồng thời "mượn" được bức tranh tổng quan từ subquery để thực hiện phép trừ toán học trên mỗi dòng.
*/

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    title VARCHAR(100),
    price DECIMAL(10, 2)
);

INSERT INTO Courses VALUES
(1, 'Course A', 500000.00),
(2, 'Course B', 300000.00),
(3, 'Course C', 400000.00),
(4, 'Course D', 600000.00),
(5, 'Course E', 200000.00);

SELECT 
    title, 
    price, 
    price - (SELECT AVG(price) FROM Courses) AS Price_Difference
FROM Courses;