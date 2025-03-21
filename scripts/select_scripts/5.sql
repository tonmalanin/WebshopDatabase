SELECT c.category_name, COUNT(p.product_id) AS product_count
FROM shop.categories c
LEFT JOIN shop.products p ON c.category_id = p.category_id
GROUP BY c.category_name
ORDER BY product_count DESC
LIMIT 1;
-- Находит категорию, в которой больше всего товаров.
