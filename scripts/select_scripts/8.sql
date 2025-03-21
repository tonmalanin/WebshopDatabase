SELECT u.user_id, concat(u.first_name, ' ', u.last_name) as user_name
FROM shop.users u
WHERE EXISTS (
    SELECT 1 FROM shop.orders o WHERE o.user_id = u.user_id
)
AND NOT EXISTS (
    SELECT 1 FROM shop.payments p
    JOIN shop.orders o ON p.order_id = o.order_id
    WHERE o.user_id = u.user_id
);
-- Выводит пользователей, которые оформили заказ, но не оплатили ни один из них.
