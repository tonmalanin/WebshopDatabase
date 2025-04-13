SELECT p.product_id, p.name, c.category_name
FROM Shop.Products p
INNER JOIN Shop.Categories c ON p.category_id = c.category_id;
-- Выводит список товаров с их категориями, объединяя таблицы products и categories.
