SELECT o.order_id, o.user_id, o.total_amount, o.status
FROM Shop.Orders o
LEFT JOIN Shop.Payments p ON o.order_id = p.order_id
WHERE p.payment_id IS NULL;
-- Выводит заказы, которые ещё не были оплачены.
