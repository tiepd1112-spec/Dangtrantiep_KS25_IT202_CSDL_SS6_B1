-- Vì ở đây where làm việc dữ liệu thô xử lý từng bước, sum là bước tổng hợp tổng nên không phù hợp sử dụng
SELECT city, SUM(total_price)
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;