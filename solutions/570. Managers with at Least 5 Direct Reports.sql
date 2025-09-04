WITH managers AS
(
    SELECT managerId
    FROM Employee
    GROUP BY managerId
    HAVING COUNT(*) >= 5
) 
SELECT name FROM Employee
JOIN managers ON
Employee.id = managers.managerId;