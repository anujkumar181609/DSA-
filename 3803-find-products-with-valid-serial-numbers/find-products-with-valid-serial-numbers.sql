SELECT * 
FROM products
WHERE REGEXP_LIKE(description, '(\\s|^)SN\\d{4}-\\d{4}(\\s|$)', 'c')
ORDER BY product_id ASC;
