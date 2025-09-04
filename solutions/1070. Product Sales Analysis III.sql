WITH firstYearOfProduct AS (
    SELECT product_id, MIN(year) AS first_year
    FROM Sales
    GROUP BY product_id
)
SELECT f.product_id, f.first_year, quantity, price
FROM firstYearOfProduct f
JOIN Sales s
ON s.product_id = f.product_id AND s.year = f.first_year;