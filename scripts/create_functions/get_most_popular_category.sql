CREATE OR REPLACE FUNCTION shop.get_most_popular_category() RETURNS text
AS $$
    SELECT c.category_name
    FROM shop.Categories c
    JOIN shop.Products p ON p.category_id = c.category_id
    JOIN shop.OrderItems oi ON oi.product_id = p.product_id
    GROUP BY c.category_id, c.category_name
    ORDER BY COUNT(oi.order_item_id) DESC
    LIMIT 1;
$$ LANGUAGE sql;
