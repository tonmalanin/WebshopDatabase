-- Все заказы с деталями по товарам и пользователям
CREATE OR REPLACE VIEW shop.detailed_orders AS
SELECT
    o.order_id,
    o.order_date,
    o.total_amount,
    o.status AS order_status,
    u.first_name || ' ' || u.last_name AS customer_name,
    u.email,
    p.name AS product_name,
    oi.quantity,
    oi.price_at_order
FROM shop.orders o
JOIN shop.users u on o.user_id = u.user_id
JOIN shop.orderitems oi on o.order_id = oi.order_id
JOIN shop.products p on oi.product_id = p.product_id;
