/* 
   This query analyze purchase rate by visitor type.
*/

SELECT
    visitor_type,
    COUNT(*) AS sessions,
    SUM(purchased) AS purchases,
    ROUND(
        100.0 * SUM(purchased)
        / NULLIF(COUNT(*), 0), 2
    ) AS conversion_rate
FROM shopping_sessions
GROUP BY visitor_type
ORDER BY conversion_rate DESC;

/* 
   This query analyze weekend vs weekday performance.
*/

SELECT
    CASE
        WHEN Weekend = 1 THEN 'Weekend'
        ELSE 'Weekday'
    END AS day_type,
    COUNT(*) AS sessions,
    SUM(purchased) AS purchases,
    ROUND(
        100.0 * SUM(purchased)
        / NULLIF(COUNT(*), 0), 2
    ) AS conversion_rate
FROM shopping_sessions
GROUP BY Weekend;


/* 
   This query analyze browsing activity and conversion.
*/

SELECT
    CASE
        WHEN product_pages < 5 THEN '0-4 pages'
        WHEN product_pages < 15 THEN '5-14 pages'
        WHEN product_pages < 30 THEN '15-29 pages'
        ELSE '30+ pages'
    END AS browsing_segment,
    COUNT(*) AS sessions,
    SUM(purchased) AS purchases,
    ROUND(
        100.0 * SUM(purchased)
        / NULLIF(COUNT(*), 0), 2
    ) AS conversion_rate
FROM shopping_sessions
GROUP BY browsing_segment
ORDER BY
    CASE browsing_segment
        WHEN '0-4 pages' THEN 1
        WHEN '5-14 pages' THEN 2
        WHEN '15-29 pages' THEN 3
        ELSE 4
    END;
	
/* 
   This query analyze conversion by traffic type.
*/

SELECT
    traffic_type,
    COUNT(*) AS sessions,
    SUM(purchased) AS purchases,
    ROUND(
        100.0 * SUM(purchased)
        / NULLIF(COUNT(*), 0), 2
    ) AS conversion_rate
FROM shopping_sessions
GROUP BY traffic_type
ORDER BY conversion_rate DESC;
