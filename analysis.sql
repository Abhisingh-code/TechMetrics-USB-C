SELECT 
    COUNT(*) AS total_products,
    ROUND(AVG(current_price), 0) AS avg_price,
    ROUND(AVG(discount_percent), 1) AS avg_discount,
    ROUND(AVG(rating), 2) AS avg_rating,
    SUM(num_reviews) AS total_reviews
FROM products;

SELECT 
    price_tier,
    COUNT(*) AS products,
    ROUND(AVG(current_price), 0) AS avg_price,
    ROUND(AVG(discount_percent), 1) AS avg_discount,
    ROUND(AVG(rating), 2) AS avg_rating
FROM products
GROUP BY price_tier
ORDER BY avg_price;

SELECT 
    brand,
    COUNT(*) AS total_products,
    ROUND(AVG(discount_percent), 1) AS avg_discount,
    ROUND(AVG(rating), 2) AS avg_rating
FROM products
GROUP BY brand
ORDER BY total_products DESC
LIMIT 10;

SELECT 
    CASE 
        WHEN discount_percent < 30 THEN 'Low Discount (<30%)'
        WHEN discount_percent BETWEEN 30 AND 60 THEN 'Medium Discount (30-60%)'
        ELSE 'High Discount (>60%)'
    END AS discount_category,
    COUNT(*) AS products,
    ROUND(AVG(rating), 2) AS avg_rating,
    ROUND(AVG(num_reviews), 0) AS avg_reviews
FROM products
GROUP BY discount_category
ORDER BY avg_rating DESC;

SELECT title, brand, current_price, rating, num_reviews
FROM products
ORDER BY num_reviews DESC
LIMIT 10;

SELECT brand,
       COUNT(*) AS products,
       ROUND(AVG(rating), 2) AS avg_rating,
       ROUND(AVG(discount_percent), 1) AS avg_discount
FROM products
GROUP BY brand
HAVING COUNT(*) >= 10
ORDER BY avg_rating DESC;

SELECT title, brand, current_price, original_price, discount_percent, rating
FROM products
ORDER BY discount_percent DESC
LIMIT 10;

SELECT title, brand, current_price, rating, num_reviews, discount_percent
FROM products
WHERE rating >= 4.2 AND num_reviews < 50
ORDER BY rating DESC
LIMIT 10;

SELECT price_tier,
       ROUND(AVG(discount_percent), 1) AS avg_discount,
       ROUND(AVG(rating), 2) AS avg_rating,
       COUNT(*) AS products
FROM products
GROUP BY price_tier;

SELECT brand,
       COUNT(*) AS products,
       ROUND(AVG(discount_percent), 1) AS avg_discount,
       ROUND(AVG(rating), 2) AS avg_rating
FROM products
GROUP BY brand
HAVING COUNT(*) >= 8
ORDER BY avg_discount DESC
LIMIT 10;

SELECT 
    CASE 
        WHEN rating >= 4.5 THEN 'Excellent (4.5+)'
        WHEN rating >= 4.0 THEN 'Very Good (4.0-4.4)'
        WHEN rating >= 3.0 THEN 'Average (3.0-3.9)'
        WHEN rating > 0 THEN 'Poor (<3.0)'
        ELSE 'No Rating'
    END AS rating_category,
    COUNT(*) AS products
FROM products
GROUP BY rating_category
ORDER BY products DESC;

SELECT 
    CASE 
        WHEN discount_percent >= 60 THEN 'High Discount'
        WHEN discount_percent >= 30 THEN 'Medium Discount'
        ELSE 'Low Discount'
    END AS discount_level,
    ROUND(AVG(num_reviews), 0) AS avg_reviews,
    ROUND(AVG(rating), 2) AS avg_rating,
    COUNT(*) AS products
FROM products
GROUP BY discount_level;