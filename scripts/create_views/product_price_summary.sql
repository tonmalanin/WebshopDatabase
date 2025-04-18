-- Актуальные цены товаров с датой последнего изменения
CREATE VIEW shop.product_price_summary AS
SELECT
    p.product_id,
    p.name AS product_name,
    p.price AS current_price,
    (SELECT MAX(history_dttm)
     FROM shop.productprices pp
     WHERE pp.product_id = p.product_id
    ) AS last_price_change
FROM shop.products p;
