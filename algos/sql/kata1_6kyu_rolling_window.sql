
SELECT id, pricing_version, 
ROUND(AVG(id) OVER (ORDER BY pricing_version ROWS BETWEEN CURRENT ROW AND 4 FOLLOWING), 2)::VARCHAR AS row_num 
FROM calculations
LIMIT (SELECT COUNT(*) FROM calculations) - 4;

SELECT * FROM (
  SELECT
  MIN(depth) OVER (ORDER BY depth ASC ROWS BETWEEN CURRENT ROW AND 4 FOLLOWING) as start_depth,
  MAX(depth) OVER (ORDER BY depth ASC ROWS BETWEEN CURRENT ROW AND 4 FOLLOWING) as end_depth,
  ROUND(SUM(ktim) OVER (
    ORDER BY depth ASC ROWS BETWEEN CURRENT ROW AND 4 FOLLOWING
  )::NUMERIC, 2)::VARCHAR as total_ktim
  FROM ktim1
  WHERE ktim IS NOT NULL
  LIMIT (SELECT COUNT(*) FROM ktim1) - 4
)
ORDER BY CAST(total_ktim AS float) DESC, start_depth;