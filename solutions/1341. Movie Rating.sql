WITH res1 AS(
    SELECT u.name, COUNT(mr.rating) as n_ratings
        FROM Users u
        JOIN MovieRating mr
        ON u.user_id = mr.user_id
        GROUP BY u.name
        ORDER BY n_ratings DESC, name ASC LIMIT 1
),
res2 AS(
    SELECT title, AVG(mr.rating) AS avgrating
        FROM Movies m
        JOIN MovieRating mr
        ON m.movie_id = mr.movie_id
        WHERE mr.created_at BETWEEN '2020-02-01' AND '2020-02-29'
        GROUP BY title
        ORDER BY avgrating DESC, title ASC LIMIT 1
)
SELECT name AS results FROM res1
UNION ALL
SELECT title FROM res2;