INSERT INTO fact_ticket_sales (
    booking_id,
    customer_id,
    movie_id,
    screen_id,
    date_id,
    tickets_sold,
    total_revenue,
    convenience_fees
)
SELECT
    b.booking_id,
    b.customer_id,
    m.movie_id,
    s.screen_id,
    d.date_id,
    COUNT(t.ticket_id) AS tickets_sold,
    SUM(t.price) AS total_revenue,
    SUM(t.convenience_fee) AS convenience_fees
FROM booking b
JOIN ticket t ON b.booking_id = t.booking_id
JOIN movie m ON b.movie_id = m.movie_id
JOIN screen s ON b.screen_id = s.screen_id
JOIN dim_date d ON b.booking_date = d.date
GROUP BY
    b.booking_id,
    b.customer_id,
    m.movie_id,
    s.screen_id,
    d.date_id;
