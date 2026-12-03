/* 
   This query checks the dataset.
   
*/

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT campaign_id) AS unique_campaigns,
    SUM(CASE
        WHEN spend IS NULL OR spend < 0
        THEN 1 ELSE 0
    END) AS invalid_spend_rows,
    SUM(CASE
        WHEN impressions < 0 OR clicks < 0
          OR conversions < 0 OR revenue < 0
        THEN 1 ELSE 0
    END) AS invalid_metric_rows
FROM marketing_campaigns;

/* 
   This query is for the overall marketing performance.
*/

SELECT
    COUNT(*) AS campaigns,
    ROUND(SUM(spend), 2) AS total_spend,
    ROUND(SUM(revenue), 2) AS total_revenue,
    SUM(conversions) AS total_conversions,
    ROUND(
        SUM(revenue) / NULLIF(SUM(spend), 0),
        2
    ) AS overall_roas
FROM marketing_campaigns;

/* 
   This query compares advertising channels.
   
*/

SELECT
    channel,
    COUNT(*) AS campaign_count,
    ROUND(SUM(spend), 2) AS total_spend,
    ROUND(SUM(revenue), 2) AS total_revenue,
    SUM(conversions) AS conversions,
    ROUND(
        100.0 * SUM(clicks)
        / NULLIF(SUM(impressions), 0), 2
    ) AS ctr_pct,
    ROUND(
        100.0 * SUM(conversions)
        / NULLIF(SUM(clicks), 0), 2
    ) AS conversion_rate_pct,
    ROUND(
        SUM(spend)
        / NULLIF(SUM(conversions), 0), 2
    ) AS cpa,
    ROUND(
        SUM(revenue)
        / NULLIF(SUM(spend), 0), 2
    ) AS roas
FROM marketing_campaigns
GROUP BY channel
ORDER BY roas DESC;

/* 
   This query identifies potentially underperforming campaigns.
*/

SELECT
    campaign_name,
    channel,
    spend,
    revenue,
    conversions,
    ROUND(
        revenue / NULLIF(spend, 0), 2
    ) AS roas
FROM marketing_campaigns
WHERE spend > 0
ORDER BY roas ASC
LIMIT 10;

/* 
   This query checks campaigns exceeding their budgets.
*/

SELECT
    campaign_name,
    channel,
    budget,
    spend,
    ROUND(spend - budget, 2) AS overspend_amount
FROM marketing_campaigns
WHERE spend > budget
ORDER BY overspend_amount DESC;

/* 
   This query compares campaigns by year.
*/

SELECT
    SUBSTR(start_date, 1, 4) AS campaign_start_year,
    ROUND(SUM(spend), 2) AS total_spend,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(
        SUM(revenue) / NULLIF(SUM(spend), 0), 2
    ) AS roas
FROM marketing_campaigns
GROUP BY SUBSTR(start_date, 1, 4)
ORDER BY campaign_start_year;



