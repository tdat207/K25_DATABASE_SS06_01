SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMLETED'  
GROUP BY city
HAVING SUM(total_price) > 0;
/*
Nguyên nhân: Theo thứ tự chạy của SQL, WHERE sẽ lọc dữ liệu thô trước khi GROUP BY kịp gom nhóm. 
Tại thời điểm đó, máy chưa tính ra "Tổng doanh thu" nên không thể đem đi so sánh được.
Cách fix: Phải đưa điều kiện lọc doanh thu xuống mệnh đề HAVING để máy tính toán xong xuôi rồi mới lọc.
*/