SELECT price_id, product_id, price, history_dttm
FROM (
    SELECT price_id, product_id, price, history_dttm,
           ROW_NUMBER() OVER (PARTITION BY product_id ORDER BY history_dttm DESC) AS rnk
    FROM shop.productprices
) sub
WHERE rnk <= 3;
-- Выводит три последние изменения цены для каждого товара.
