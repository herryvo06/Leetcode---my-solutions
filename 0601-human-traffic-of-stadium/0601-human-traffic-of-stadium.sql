# Write your MySQL query statement below
WITH grp AS (
    SELECT id, visit_date, people,
           id - ROW_NUMBER() OVER (ORDER BY id) AS g
    FROM Stadium
    WHERE people >= 100
),
cnt AS (
    SELECT id, visit_date, people,
           COUNT(*) OVER (PARTITION BY g) AS n
    FROM grp
)
SELECT id, visit_date, people
FROM cnt
WHERE n >= 3
ORDER BY visit_date;
