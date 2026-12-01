-- First 4kyu SQL kata, wasn't too hard. CTE (not needed) + window function

WITH cte AS (
	SELECT date_trunc('month', created_at)::date as date, COUNT(title) as count
	FROM posts
	GROUP BY date
	ORDER BY date
)
SELECT *, ROUND(100 * (count - LAG(count) OVER(ORDER BY date))::numeric / 
	LAG(count) OVER(ORDER BY date), 1) || '%' as percent_growth
FROM cte;
