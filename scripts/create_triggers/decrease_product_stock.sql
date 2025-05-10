-- Триггер: обновлять stock при добавлении позиции в заказ
CREATE OR REPLACE FUNCTION Shop.decrease_product_stock()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE Shop.Products
    SET stock = stock - NEW.quantity
    WHERE product_id = NEW.product_id;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_decrease_stock
AFTER INSERT ON Shop.OrderItems
FOR EACH ROW
EXECUTE FUNCTION Shop.decrease_product_stock();
