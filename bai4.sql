SELECT 
    hotel_id,
    COUNT(*) AS so_don_thanh_cong,
    AVG(total_price) AS doanh_thu_trung_binh
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING COUNT(*) >= 50
   AND AVG(total_price) > 3000000;