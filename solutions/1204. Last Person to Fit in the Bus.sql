WITH orderedSet AS(
    SELECT person_name, turn, SUM(weight) OVER(ORDER BY turn) AS total
        FROM Queue
)
SELECT person_name
    FROM orderedSet
    WHERE total <= 1000
    ORDER BY total DESC
    LIMIT 1;