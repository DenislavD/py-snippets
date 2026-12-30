-- Useful SQL functions

NULLIF(clan,'') -- sets '' to NULL

date_trunc('month', created_at);

UNNEST(Array[1, 2, 3, 4]); -- to column
SELECT MIN(a) FROM UNNEST(Array[1, 2, 3, 4]) AS a; -- with FROM LATERAL??
array_agg(age) -- opposite of UNNEST

CONCAT_WS(' ', prefix, first, last, suffix) as title
GREATEST(1, 3) AND LEAST(3, 1)

WITH RECURSIVE t AS (
  SELECT non-recursive
 UNION ALL
  SELECT recursive self-referencing
)

SELECT 0.12345::NUMERIC(4, 3) # 0.123: 4 total digits, 3 of them after the decimal







-- Combos
WITH special_sales AS (
  SELECT * FROM sales WHERE price > 90
)
SELECT * FROM departments 
WHERE id IN (SELECT department_id FROM special_sales); -- semi-join :O

-- pivot in SQL
SELECT * FROM CROSSTAB('
SELECT p.name, d.detail, COALESCE(COUNT(*), 0) as val
  FROM products AS p
  LEFT JOIN details AS d ON p.id = d.product_id
  GROUP BY p.name, d.detail
  ORDER BY 1, 2', -- first and second column
  'SELECT DISTINCT(detail) FROM details ORDER BY 1')
AS ct(name text, bad bigint, good bigint, ok bigint);

-- Lateral join for Top N
SELECT c.id AS category_id, c.category, p.title, p.views, p.id AS post_id
FROM categories AS c
LEFT JOIN LATERAL ( -- executes it for every row, like correlated subquery
  SELECT * FROM posts AS p
  WHERE p.category_id = c.id
  ORDER BY p.views DESC, p.id
  LIMIT 2
) as p ON true
ORDER BY c.category, p.views DESC, p.id;


-- Notes
HAVING count(name) >= 10 -- cannot use the SELECT alias here

