-- Together with Neti, was quite hard
WITH data AS (
    SELECT date, customer_id, name,
        UNNEST(array_agg(name) OVER ( 
            PARTITION BY customer_id
            ORDER BY date ASC
            RANGE BETWEEN INTERVAL '2' DAY PRECEDING AND CURRENT ROW -- key!!
            -- RANGE '2 days' PRECEDING
        )) AS a_names
    FROM customers
)
SELECT date, customer_id, name,  COUNT(DISTINCT a_names) AS count
FROM data
GROUP BY date, customer_id, name
ORDER BY date ASC, customer_id DESC, name ASC;