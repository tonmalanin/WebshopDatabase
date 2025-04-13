-- Все заказы с деталями по товарам и пользователям
CREATE OR REPLACE VIEW detailed_orders AS
SELECT
    o.order_id,
    o.order_date,
    o.total_amount,
    o.status AS order_status,
    u.first_name || ' ' || u.last_name AS customer_name,
    u.email,
    oi.product_id,
    p.name AS product_name,
    oi.quantity,
    oi.price_at_order
FROM shop.orders o
NATURAL JOIN shop.users u
NATURAL JOIN shop.orderitems oi
NATURAL JOIN shop.products p
