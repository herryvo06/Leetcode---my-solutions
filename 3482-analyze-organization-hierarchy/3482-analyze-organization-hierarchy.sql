# Write your MySQL query statement below
WITH RECURSIVE levels AS (
    SELECT employee_id, 1 AS level
    FROM Employees
    WHERE manager_id IS NULL
    UNION ALL
    SELECT e.employee_id, l.level + 1
    FROM Employees e
    JOIN levels l ON e.manager_id = l.employee_id
),
tree AS (
    SELECT employee_id AS boss, employee_id AS member, salary
    FROM Employees
    UNION ALL
    SELECT t.boss, e.employee_id, e.salary
    FROM tree t
    JOIN Employees e ON e.manager_id = t.member
)
SELECT e.employee_id, e.employee_name, l.level,
       COUNT(*) - 1 AS team_size,
       SUM(t.salary) AS budget
FROM Employees e
JOIN levels l ON l.employee_id = e.employee_id
JOIN tree t ON t.boss = e.employee_id
GROUP BY e.employee_id, e.employee_name, l.level
ORDER BY l.level, budget DESC, e.employee_name;
