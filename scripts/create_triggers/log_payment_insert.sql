-- Триггер: логировать оплату в таблицу payment_logs
CREATE TABLE Shop.PaymentLogs (
    log_id SERIAL PRIMARY KEY,
    payment_id INT,
    order_id INT,
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    action TEXT
);

CREATE OR REPLACE FUNCTION Shop.log_payment_insert()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO Shop.PaymentLogs (payment_id, order_id, action)
    VALUES (NEW.payment_id, NEW.order_id, 'INSERT');
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_log_payment_insert
AFTER INSERT ON Shop.Payments
FOR EACH ROW
EXECUTE FUNCTION Shop.log_payment_insert();
