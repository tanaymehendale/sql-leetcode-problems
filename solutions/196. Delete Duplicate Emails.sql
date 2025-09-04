WITH cte as (
    SELECT MIN(id) AS id, email
    FROM person
    GROUP BY email
    HAVING COUNT(email)>1
)
DELETE FROM person 
WHERE email IN (SELECT email FROM cte) AND id NOT IN (SELECT id FROM cte);