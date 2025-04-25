-- Функция: Получить общую сумму всех заказов пользователя
CREATE OR REPLACE FUNCTION shop.get_total_spent_by_user(p_user_id INT)
RETURNS NUMERIC AS $$
BEGIN
    RETURN (
        SELECT COALESCE(SUM(total_amount), 0)
        FROM shop.orders
        WHERE user_id = p_user_id
    );
END;
$$ LANGUAGE plpgsql;
