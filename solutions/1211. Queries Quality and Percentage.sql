SELECT 
    q.query_name,
    ROUND(AVG(rating/position),2) AS quality, 
    ROUND(
        (SELECT COUNT(query_name) FROM Queries WHERE rating < 3 AND query_name = q.query_name) *100
        / 
        COUNT(*)
    , 2) AS poor_query_percentage

FROM Queries q
GROUP BY query_name;