Moive Ticket Sales Data Warehouse

Project Overview
THis project designs a small Data Warehouse usin a Star Schema to analyze movie ticket sales data.

The foal is to transform transactional(OLTP) booking data into analytical format for reporting and business insights.

Business Problem
1. Total tickets sold movie
2. Revenue generated per cinema
3. Daily ticket sales trends
4. Total convenience fee collected

OTLP schema (Source System)
the transactional system contains the following tables;
1.customer
2.movie
3.booking
4.ticket
5.screen

Star schema (Data Warehouse Design)
Fact Table
fact_ticket_sales

measures:
1.tickets_sold
2.total_revenue
3.convenience_fees

Foreign keys:
1.customer_id
2.movie_id
3.screen_id
4.date_id

Dimension Table
dim_customer
customer_id
age
gender

dim_movie
movie_id
movie_name
language
duration

dim_screen
screen_id
cinema_name
city
screen_type

dim_date
date_id
date
day
month
year

ETL process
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
    b.movie_id,
    b.screen_id,
    d.date_id,
    COUNT(t.ticket_id) AS tickets_sold,
    SUM(t.price) AS total_revenue,
    SUM(t.convenience_fee) AS convenience_fees
FROM booking b
JOIN ticket t ON b.booking_id = t.booking_id
JOIN dim_date d ON b.booking_date = d.date
GROUP BY
    b.booking_id,
    b.customer_id,
    b.movie_id,
    b.screen_id,
    d.date_id;
