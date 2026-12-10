WITH weekly_meetings AS (
    SELECT employee_id,
           YEARWEEK(meeting_date, 3) AS week,
           SUM(duration_hours) AS total_hours
    FROM meetings
    GROUP BY employee_id, YEARWEEK(meeting_date, 3)
    HAVING SUM(duration_hours) > 20
)

SELECT e.employee_id,
       e.employee_name,
       e.department,
       COUNT(*) AS meeting_heavy_weeks
FROM employees e
JOIN weekly_meetings w
    ON e.employee_id = w.employee_id
GROUP BY e.employee_id, e.employee_name, e.department
HAVING COUNT(*) >= 2
ORDER BY meeting_heavy_weeks DESC, employee_name ASC;