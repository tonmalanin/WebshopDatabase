SELECT order_id, user_id, order_date, total_amount
FROM Shop.Orders
WHERE total_amount > 50000
ORDER BY total_amount DESC;
-- Выводит заказы с суммой более 50,000, отсортированные от самого дорогого к самому дешёвому.
