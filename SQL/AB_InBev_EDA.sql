SELECT * FROM global_performance;

SELECT * FROM global_growth;

SELECT * FROM regional_performance;

SELECT * FROM regional_growth;

SELECT * FROM digital_commerce;


SELECT DISTINCT Metric, Unit
FROM global_performance;

SELECT DISTINCT Metric, Unit
FROM regional_performance;

SELECT DISTINCT Region
FROM regional_performance;

SELECT DISTINCT Year, Quarter
FROM global_performance
ORDER BY Year, Quarter;


SELECT 'global_performance' AS Table_Name, 
       COUNT(*) AS Total_Records
FROM global_performance
UNION ALL
SELECT 'digital_commerce' , COUNT(*) as Total_Records 
FROM digital_commerce
UNION ALL
SELECT 'global_growth',COUNT(*) as Total_Records 
FROM global_growth
UNION ALL
SELECT 'regional_performance',COUNT(*) as Total_Records 
FROM regional_performance
UNION ALL
SELECT 'regional_growth',COUNT(*) as Total_Records 
FROM regional_growth;


SELECT `Year` , `Quarter` , Metric  , count(*) as record_count
FROM global_performance
GROUP BY `Year` , `Quarter` , Metric
HAVING record_count > 1; 


SELECT 
    COUNT(*) - COUNT(`Year`) AS Year_Nulls,
    COUNT(*) - COUNT(`Quarter`) AS Quarter_Nulls,
    COUNT(*) - COUNT(Metric) AS Metric_Nulls,
    COUNT(*) - COUNT(`Value`) AS Value_Nulls,
    COUNT(*) - COUNT(Unit) AS Unit_Nulls
FROM global_performance;

SELECT * 
FROM ab_inbev.global_growth
WHERE Organic_Growth_Pct IS NULL;


SELECT `Year` , `Quarter` , Metric  , Region , COUNT(*) AS Duplicate_count
 FROM ab_inbev.regional_performance
 group by `Year` , `Quarter` , Metric  , Region 
 having Duplicate_count > 1;

;


SELECT `Year`, Quarter, ROUND(Value, 2) AS revenue
FROM global_performance
WHERE Metric = 'Revenue'
ORDER BY `Year`, Quarter;

SELECT `Year`, ROUND(SUM(Value), 2) AS total_revenue
FROM global_performance
WHERE Metric = 'Revenue'
GROUP BY `Year`;

SELECT Quarter,
    ROUND(Organic_Growth_Pct, 2) AS organic_growth,
    ROUND(Reported_YoY_Growth_Pct, 2) AS reported_growth
FROM global_growth
WHERE Metric = 'Revenue'
ORDER BY Quarter;



SELECT `Year`, Quarter, ROUND(Value / 1000, 2) AS volume_million_hl
FROM global_performance
WHERE Metric = 'Volumes'
ORDER BY `Year`, Quarter;


SELECT `Year`, ROUND(SUM(Value) / 1000, 2) AS total_volume
FROM global_performance
WHERE Metric = 'Volumes'
GROUP BY `Year`
ORDER BY `Year`;


SELECT `Year`, Quarter, Metric, ROUND(Value / 1000, 2) AS volume_million_hl
FROM global_performance
WHERE Metric IN ('Beer', 'Non-Beer')
ORDER BY `Year`, Quarter, Metric;


SELECT Quarter, Metric,
    ROUND(Organic_Growth_Pct, 2) AS organic_growth,
    ROUND(Reported_YoY_Growth_Pct, 2) AS reported_growth
FROM global_growth
WHERE Metric IN ('Volumes', 'Beer', 'Non-Beer')
ORDER BY Quarter, Metric;


SELECT `Year`, Quarter, ROUND(Value / 1000, 2) AS volume_million_hl
FROM global_performance
WHERE Metric = 'Volumes'
ORDER BY Value DESC
LIMIT 1;


SELECT `Year`, Quarter,
    ROUND(SUM(CASE WHEN Metric = 'Revenue' THEN Value END) * 1000 /
    NULLIF(SUM(CASE WHEN Metric = 'Volumes' THEN Value END), 0), 2)
    AS revenue_per_hl
FROM global_performance
WHERE Metric IN ('Revenue', 'Volumes')
GROUP BY `Year`, Quarter
ORDER BY `Year`, Quarter;




SELECT `Year`, Quarter, Metric, ROUND(Value, 2) AS profit
FROM global_performance
WHERE Metric IN ('Gross profit', 'Normalized EBITDA', 'Normalized EBIT')
ORDER BY `Year`, Quarter, Metric;


SELECT `Year`, Metric, ROUND(SUM(Value), 2) AS total_profit
FROM global_performance
WHERE Metric IN ('Gross profit', 'Normalized EBITDA', 'Normalized EBIT')
GROUP BY `Year`, Metric
ORDER BY `Year`, Metric;


SELECT `Year`, Quarter, Metric, ROUND(Value, 2) AS margin
FROM global_performance
WHERE Metric IN ('Gross margin', 'Normalized EBITDA margin', 'Normalized EBIT margin')
ORDER BY `Year`, Quarter, Metric;


SELECT Quarter, Metric,
    ROUND(Organic_Growth_Pct, 2) AS organic_growth,
    ROUND(Reported_YoY_Growth_Pct, 2) AS reported_growth
FROM global_growth
WHERE Metric IN ('Gross profit', 'Normalized EBITDA', 'Normalized EBIT')
ORDER BY Quarter, Metric;


SELECT Quarter, Metric,
    Margin_Change_bps AS organic_margin_change,
    Reported_Margin_Change_bps AS reported_margin_change
FROM global_growth
WHERE Metric IN ('Gross margin', 'Normalized EBITDA margin', 'Normalized EBIT margin')
ORDER BY Quarter, Metric;


SELECT `Year`, Quarter, ROUND(Value, 2) AS ebitda
FROM global_performance
WHERE Metric = 'Normalized EBITDA'
ORDER BY Value DESC
LIMIT 1;


SELECT `Year`, Quarter, Metric, ROUND(Value, 2) AS profit
FROM global_performance
WHERE Metric IN ('Profit attributable to equity holders of AB InBev', 'Underlying Profit')
ORDER BY `Year`, Quarter, Metric;


SELECT `Year`, Quarter, Metric, ROUND(Value, 2) AS eps
FROM global_performance
WHERE Metric IN ('Basic EPS', 'Underlying EPS')
ORDER BY `Year`, Quarter, Metric;

-- Regional Performance Analysis
SELECT `Year`, Quarter, Region, ROUND(Value, 2) AS revenue
FROM regional_performance
WHERE Metric = 'Revenue'
ORDER BY `Year`, Quarter, revenue DESC;


SELECT `Year`, Region, ROUND(SUM(Value), 2) AS total_revenue
FROM regional_performance
WHERE Metric = 'Revenue'
GROUP BY `Year`, Region
ORDER BY `Year`, total_revenue DESC;


SELECT `Year`, Quarter, Region, ROUND(Value / 1000, 2) AS volume_million_hl
FROM regional_performance
WHERE Metric = 'Volumes'
ORDER BY `Year`, Quarter, volume_million_hl DESC;


SELECT `Year`, Region, ROUND(SUM(Value), 2) AS total_ebitda
FROM regional_performance
WHERE Metric = 'Normalized EBITDA'
GROUP BY `Year`, Region
ORDER BY `Year`, total_ebitda DESC;


SELECT `Year`, Quarter, Region, ROUND(Value, 2) AS ebitda_margin
FROM regional_performance
WHERE Metric = 'Normalized EBITDA margin'
ORDER BY `Year`, Quarter, ebitda_margin DESC;


SELECT Quarter, Region,
    ROUND(Organic_Growth_Pct, 2) AS organic_growth,
    ROUND(Reported_YoY_Growth_Pct, 2) AS reported_growth
FROM regional_growth
WHERE Metric = 'Revenue'
ORDER BY Quarter, organic_growth DESC;


SELECT Quarter, Region,
    ROUND(Organic_Growth_Pct, 2) AS volume_growth
FROM regional_growth
WHERE Metric = 'Volumes'
ORDER BY Quarter, volume_growth DESC;


SELECT Quarter, Region,
    ROUND(Organic_Growth_Pct, 2) AS ebitda_growth
FROM regional_growth
WHERE Metric = 'Normalized EBITDA'
ORDER BY Quarter, ebitda_growth DESC;


WITH regional_revenue AS
(
    SELECT `Year`, Region, SUM(Value) AS revenue
    FROM regional_performance
    WHERE Metric = 'Revenue'
    GROUP BY `Year`, Region
)
SELECT `Year`, Region, ROUND(revenue, 2) AS revenue,
    ROUND(revenue * 100 / SUM(revenue) OVER(PARTITION BY `Year`), 2)
    AS revenue_contribution_pct
FROM regional_revenue
ORDER BY `Year`, revenue_contribution_pct DESC;

# Organic vs Reported Growth Analysis

SELECT Quarter, Metric,
    ROUND(Organic_Growth_Pct, 2) AS organic_growth,
    ROUND(Reported_YoY_Growth_Pct, 2) AS reported_growth
FROM global_growth
WHERE Organic_Growth_Pct IS NOT NULL
AND Reported_YoY_Growth_Pct IS NOT NULL
ORDER BY Quarter, Metric;


SELECT Quarter, Metric,
    ROUND(Organic_Growth_Pct, 2) AS organic_growth,
    ROUND(Reported_YoY_Growth_Pct, 2) AS reported_growth,
    ROUND(Reported_YoY_Growth_Pct - Organic_Growth_Pct, 2) AS growth_difference
FROM global_growth
WHERE Organic_Growth_Pct IS NOT NULL
AND Reported_YoY_Growth_Pct IS NOT NULL
ORDER BY Quarter, growth_difference DESC;


SELECT Quarter, Region,
    ROUND(Organic_Growth_Pct, 2) AS organic_growth,
    ROUND(Reported_YoY_Growth_Pct, 2) AS reported_growth,
    ROUND(Reported_YoY_Growth_Pct - Organic_Growth_Pct, 2) AS growth_difference
FROM regional_growth
WHERE Metric = 'Revenue'
ORDER BY Quarter, growth_difference DESC;


SELECT Quarter, Region, Metric,
    ROUND(Organic_Growth_Pct, 2) AS organic_growth,
    ROUND(Reported_YoY_Growth_Pct, 2) AS reported_growth
FROM regional_growth
WHERE Organic_Growth_Pct > 0
AND Reported_YoY_Growth_Pct < 0
AND Metric IN ('Revenue', 'Volumes', 'Normalized EBITDA')
ORDER BY Quarter, Region;


SELECT Quarter, Region, Metric,
    ROUND(Organic_Growth_Pct, 2) AS organic_growth,
    ROUND(Reported_YoY_Growth_Pct, 2) AS reported_growth
FROM regional_growth
WHERE Organic_Growth_Pct < 0
AND Reported_YoY_Growth_Pct > 0
AND Metric IN ('Revenue', 'Volumes', 'Normalized EBITDA')
ORDER BY Quarter, Region;


#Quarter-over-Quarter (QoQ) Analysis

WITH quarterly_revenue AS
(
    SELECT `Year`, Quarter, Value AS revenue,
        LAG(Value) OVER(PARTITION BY `Year` ORDER BY Quarter) AS previous_revenue
    FROM global_performance
    WHERE Metric = 'Revenue'
)
SELECT `Year`, Quarter, revenue, previous_revenue,
    ROUND((revenue - previous_revenue) * 100 /
    NULLIF(previous_revenue, 0), 2) AS qoq_growth
FROM quarterly_revenue
ORDER BY `Year`, Quarter;


WITH quarterly_volume AS
(
    SELECT `Year`, Quarter, Value AS volume,
        LAG(Value) OVER(PARTITION BY `Year` ORDER BY Quarter) AS previous_volume
    FROM global_performance
    WHERE Metric = 'Volumes'
)
SELECT `Year`, Quarter, volume, previous_volume,
    ROUND((volume - previous_volume) * 100 /
    NULLIF(previous_volume, 0), 2) AS qoq_growth
FROM quarterly_volume
ORDER BY `Year`, Quarter;


WITH quarterly_ebitda AS
(
    SELECT `Year`, Quarter, Value AS ebitda,
        LAG(Value) OVER(PARTITION BY `Year` ORDER BY Quarter) AS previous_ebitda
    FROM global_performance
    WHERE Metric = 'Normalized EBITDA'
)
SELECT `Year`, Quarter, ebitda, previous_ebitda,
    ROUND((ebitda - previous_ebitda) * 100 /
    NULLIF(previous_ebitda, 0), 2) AS qoq_growth
FROM quarterly_ebitda
ORDER BY `Year`, Quarter;


WITH regional_revenue AS
(
    SELECT `Year`, Quarter, Region, Value AS revenue,
        LAG(Value) OVER(PARTITION BY `Year`, Region ORDER BY Quarter)
        AS previous_revenue
    FROM regional_performance
    WHERE Metric = 'Revenue'
)
SELECT `Year`, Quarter, Region, revenue, previous_revenue,
    ROUND((revenue - previous_revenue) * 100 /
    NULLIF(previous_revenue, 0), 2) AS qoq_growth
FROM regional_revenue
ORDER BY `Year`, Quarter, qoq_growth DESC;


#Regional Ranking Analysis

SELECT `Year`, Quarter, Region, ROUND(Value, 2) AS revenue,
    DENSE_RANK() OVER(PARTITION BY `Year`, Quarter ORDER BY Value DESC) AS revenue_rank
FROM regional_performance
WHERE Metric = 'Revenue'
ORDER BY `Year`, Quarter, revenue_rank;


SELECT `Year`, Quarter, Region, ROUND(Value, 2) AS ebitda,
    DENSE_RANK() OVER(PARTITION BY `Year`, Quarter ORDER BY Value DESC) AS ebitda_rank
FROM regional_performance
WHERE Metric = 'Normalized EBITDA'
ORDER BY `Year`, Quarter, ebitda_rank;


SELECT `Year`, Quarter, Region, ROUND(Value, 2) AS ebitda_margin,
    DENSE_RANK() OVER(PARTITION BY `Year`, Quarter ORDER BY Value DESC) AS margin_rank
FROM regional_performance
WHERE Metric = 'Normalized EBITDA margin'
ORDER BY `Year`, Quarter, margin_rank;


SELECT Quarter, Region, ROUND(Organic_Growth_Pct, 2) AS revenue_growth,
    DENSE_RANK() OVER(PARTITION BY Quarter ORDER BY Organic_Growth_Pct DESC) AS growth_rank
FROM regional_growth
WHERE Metric = 'Revenue'
AND Organic_Growth_Pct IS NOT NULL
ORDER BY Quarter, growth_rank;


WITH regional_revenue AS
(
    SELECT `Year`, Region, SUM(Value) AS total_revenue
    FROM regional_performance
    WHERE Metric = 'Revenue'
    GROUP BY `Year`, Region
),
ranked_regions AS
(
    SELECT *,
        DENSE_RANK() OVER(PARTITION BY `Year` ORDER BY total_revenue DESC) AS revenue_rank
    FROM regional_revenue
)
SELECT *
FROM ranked_regions
WHERE revenue_rank <= 3
ORDER BY `Year`, revenue_rank;


WITH ranked_regions AS
(
    SELECT Quarter, Region, Organic_Growth_Pct,
        DENSE_RANK() OVER(PARTITION BY Quarter ORDER BY Organic_Growth_Pct) AS growth_rank
    FROM regional_growth
    WHERE Metric = 'Revenue'
    AND Organic_Growth_Pct IS NOT NULL
)
SELECT *
FROM ranked_regions
WHERE growth_rank = 1
ORDER BY Quarter;

#Revenue and Volume Relationship Analysis

SELECT `Year`, Quarter,
    MAX(CASE WHEN Metric = 'Revenue' THEN Value END) AS revenue,
    MAX(CASE WHEN Metric = 'Volumes' THEN Value END) / 1000 AS volume_million_hl
FROM global_performance
WHERE Metric IN ('Revenue', 'Volumes')
GROUP BY `Year`, Quarter
ORDER BY `Year`, Quarter;


SELECT `Year`, Quarter, Region,
    ROUND(SUM(CASE WHEN Metric = 'Revenue' THEN Value END) * 1000 /
    NULLIF(SUM(CASE WHEN Metric = 'Volumes' THEN Value END), 0), 2)
    AS revenue_per_hl
FROM regional_performance
WHERE Metric IN ('Revenue', 'Volumes')
GROUP BY `Year`, Quarter, Region
ORDER BY `Year`, Quarter, revenue_per_hl DESC;


WITH growth AS
(
    SELECT Quarter, Region,
        MAX(CASE WHEN Metric = 'Revenue' THEN Organic_Growth_Pct END) AS revenue_growth,
        MAX(CASE WHEN Metric = 'Volumes' THEN Organic_Growth_Pct END) AS volume_growth
    FROM regional_growth
    WHERE Metric IN ('Revenue', 'Volumes')
    GROUP BY Quarter, Region
)
SELECT *,
    ROUND(revenue_growth - volume_growth, 2) AS growth_difference
FROM growth
ORDER BY Quarter, growth_difference DESC;


WITH growth AS
(
    SELECT Quarter, Region,
        MAX(CASE WHEN Metric = 'Revenue' THEN Organic_Growth_Pct END) AS revenue_growth,
        MAX(CASE WHEN Metric = 'Volumes' THEN Organic_Growth_Pct END) AS volume_growth
    FROM regional_growth
    WHERE Metric IN ('Revenue', 'Volumes')
    GROUP BY Quarter, Region
)
SELECT *
FROM growth
WHERE revenue_growth > 0
AND volume_growth < 0
ORDER BY Quarter, revenue_growth DESC;

#Digital Commerce Analysis
SELECT *
FROM digital_commerce
ORDER BY `Year`, Quarter;


SELECT Quarter, Marketplace_GMV_USD_Billion AS marketplace_gmv,
    Marketplace_GMV_Growth_Pct AS marketplace_growth
FROM digital_commerce
ORDER BY Quarter;


SELECT Quarter, BEES_GMV_USD_Billion AS bees_gmv,
    BEES_GMV_Growth_Pct AS bees_growth
FROM digital_commerce
WHERE BEES_GMV_USD_Billion IS NOT NULL
ORDER BY Quarter;


SELECT Quarter, BEES_Markets, Digital_Revenue_Share_Pct
FROM digital_commerce
ORDER BY Quarter;


SELECT `Year`,
    ROUND(SUM(Marketplace_GMV_USD_Billion), 2) AS total_marketplace_gmv
FROM digital_commerce
GROUP BY `Year`;


WITH marketplace AS
(
    SELECT Quarter, Marketplace_GMV_USD_Billion AS gmv,
        LAG(Marketplace_GMV_USD_Billion) OVER(ORDER BY Quarter) AS previous_gmv
    FROM digital_commerce
)
SELECT *,
    ROUND((gmv - previous_gmv) * 100 /
    NULLIF(previous_gmv, 0), 2) AS qoq_growth
FROM marketplace;


SELECT Quarter, Digital_Revenue_Share_Pct,
    Digital_Revenue_Share_Pct -
    LAG(Digital_Revenue_Share_Pct) OVER(ORDER BY Quarter) AS share_change
FROM digital_commerce;


SELECT Quarter, BEES_Markets,
    BEES_Markets - LAG(BEES_Markets) OVER(ORDER BY Quarter) AS market_expansion
FROM digital_commerce;


SELECT Quarter, Marketplace_GMV_USD_Billion
FROM digital_commerce
ORDER BY Marketplace_GMV_USD_Billion DESC
LIMIT 1;








USE ab_inbev;

CREATE OR REPLACE VIEW vw_global_performance AS
SELECT `Year`, Quarter, Metric, Value, Unit
FROM global_performance;


CREATE OR REPLACE VIEW vw_global_growth AS
SELECT `Year`, Comparison_Year, Quarter, Metric,
    Organic_Growth_Pct,
    Reported_YoY_Growth_Pct,
    Margin_Change_bps,
    Reported_Margin_Change_bps
FROM global_growth;


CREATE OR REPLACE VIEW vw_regional_performance AS
SELECT `Year`, Quarter, Region, Metric, Value, Unit
FROM regional_performance;


CREATE OR REPLACE VIEW vw_regional_growth AS
SELECT `Year`, Comparison_Year, Quarter, Region, Metric,
    Organic_Growth_Pct,
    Reported_YoY_Growth_Pct,
    Margin_Change_bps,
    Reported_Margin_Change_bps
FROM regional_growth;


CREATE OR REPLACE VIEW vw_digital_commerce AS
SELECT *
FROM digital_commerce;

SHOW FULL TABLES
WHERE Table_type = 'VIEW';

SHOW FULL TABLES
WHERE Table_type = 'VIEW';