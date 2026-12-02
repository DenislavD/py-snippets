-- Recursive WITH, quite cool ! and complex
-- Mine: every employee row as an anchor, needs more rows, not great
WITH RECURSIVE employee_levels AS (
    SELECT id, first_name, last_name, manager_id, 1 as level FROM employees
UNION ALL
    SELECT e.id, e.first_name, e.last_name, e.manager_id, w.level + 1
    FROM employees e, employee_levels w WHERE e.manager_id = w.id -- THIS IS A COMMA JOIN ! LOL!
)
-- SELECT * FROM employee_levels WHERE id = 3;
SELECT MAX(level) as level, id, first_name, last_name, manager_id
FROM employee_levels
GROUP BY id, first_name, last_name, manager_id
ORDER BY level, id;


-- Reference solution, top-down from the boss, no group by
WITH RECURSIVE employee_levels(id, first_name, last_name, manager_id, level) AS (
    SELECT e.*, 1
    FROM employees e
    WHERE e.manager_id IS NULL
  UNION ALL
    SELECT e.*, el.level + 1
    FROM employees e, employee_levels el 
    WHERE e.manager_id = el.id
)
SELECT *
FROM employee_levels el
ORDER BY el.level