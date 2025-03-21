SELECT status, COUNT(*) AS order_count
FROM shop.orders
GROUP BY status
HAVING COUNT(*) > 1;
-- Выводит, сколько заказов имеет каждый статус, но только для статусов, у которых более 1 заказа.
