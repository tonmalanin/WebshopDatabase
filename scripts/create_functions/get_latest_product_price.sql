-- Функция: Получить последнюю цену товара из истории цен
CREATE OR REPLACE FUNCTION shop.get_latest_product_price(p_product_id INT)
RETURNS NUMERIC AS $$
BEGIN
    RETURN (
        SELECT price
        FROM shop.ProductPrices
        WHERE product_id = p_product_id
		ORDER BY history_dttm DESC
        LIMIT 1
    );
END;
$$ LANGUAGE plpgsql;
