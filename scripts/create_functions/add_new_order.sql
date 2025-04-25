-- Процедура : Добавить новый заказ и вернуть его ID
CREATE OR REPLACE PROCEDURE shop.add_new_order(
    OUT new_order_id INT,
    IN p_user_id INT,
    IN p_total NUMERIC,
    IN p_status TEXT DEFAULT 'В обработке'
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO shop.orders(user_id, order_date, total_amount, status)
    VALUES (p_user_id, CURRENT_TIMESTAMP, p_total, p_status)
    RETURNING order_id INTO new_order_id;
END;
$$;
