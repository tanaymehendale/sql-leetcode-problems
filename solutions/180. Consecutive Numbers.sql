SELECT DISTINCT num as ConsecutiveNums
FROM
(
    SELECT num, LEAD(num, 1) OVER(ORDER BY id) AS `lead`, LAG(num, 1) OVER (ORDER BY id) AS `lag`
    FROM Logs
) t
WHERE num = `lead` and num = `lag`;