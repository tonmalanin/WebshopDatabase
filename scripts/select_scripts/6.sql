SELECT user_id, AVG(total_amount) AS avg_order_amount
FROM shop.orders
GROUP BY user_id
HAVING AVG(total_amount) > 20000;
-- Выводит пользователей, у которых средний чек больше 20,000.
