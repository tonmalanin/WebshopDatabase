SELECT u.user_id, CONCAT(u.first_name, ' ', u.last_name) as user_name
FROM Shop.Users u
WHERE EXISTS (
    SELECT 1 FROM Shop.Orders o WHERE o.user_id = u.user_id
)
AND NOT EXISTS (
    SELECT 1 FROM Shop.Payments p
    JOIN Shop.Orders o ON p.order_id = o.order_id
    WHERE o.user_id = u.user_id
);
-- Выводит пользователей, которые оформили заказ, но не оплатили ни один из них.
