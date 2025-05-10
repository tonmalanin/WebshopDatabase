-- Триггер: автоматически проставлять новую цену
CREATE OR REPLACE FUNCTION Shop.update_price()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE Shop.Products
    SET price = NEW.price
    WHERE product_id = NEW.product_id;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_update_price
AFTER INSERT ON Shop.ProductPrices
FOR EACH ROW
EXECUTE FUNCTION Shop.update_price();
