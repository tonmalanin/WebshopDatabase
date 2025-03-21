SELECT
    100.0 * COUNT(DISTINCT p.order_id) / COUNT(DISTINCT o.order_id) AS payment_percentage
FROM shop.orders o
LEFT JOIN shop.payments p ON o.order_id = p.order_id;
--  Вычисляет процент заказов, которые были оплачены.
