SELECT order_id, user_id, total_amount
FROM (
    SELECT order_id, user_id, total_amount,
           PERCENT_RANK() OVER (ORDER BY total_amount DESC) AS percentile
    FROM Shop.Orders
) sub
WHERE percentile <= 0.05;
--  Выводит заказы, которые входят в топ-5% самых дорогих.
