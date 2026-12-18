CREATE DATABASE bengaluru_air_quality;

USE bengaluru_air_quality;

CREATE TABLE air_quality (
    id INT AUTO_INCREMENT PRIMARY KEY,
    reading_date DATE NOT NULL,
    hour INT NOT NULL,
    station VARCHAR(100) NOT NULL,
    aqi DECIMAL(6,2)
);

DESCRIBE air_quality;


USE bengaluru_air_quality;

SELECT COUNT(*) AS Total_Records
FROM bengaluru_combined_aqi;


SELECT *
FROM bengaluru_combined_aqi
LIMIT 10;

DESCRIBE bengaluru_combined_aqi;


INSERT INTO air_quality (reading_date, hour, station, aqi)
SELECT
    STR_TO_DATE(
        SUBSTRING_INDEX(`Date,Hour,Station,AQI`, ',', 1),
        '%Y-%m-%d'
    ),
    CAST(
        SUBSTRING_INDEX(
            SUBSTRING_INDEX(`Date,Hour,Station,AQI`, ',', 2),
            ',', -1
        ) AS UNSIGNED
    ),
    SUBSTRING_INDEX(
        SUBSTRING_INDEX(`Date,Hour,Station,AQI`, ',', 3),
        ',', -1
    ),
    CAST(
        SUBSTRING_INDEX(`Date,Hour,Station,AQI`, ',', -1)
        AS DECIMAL(6,2)
    )
FROM bengaluru_combined_aqi;




SELECT COUNT(*) AS Total_Records
FROM air_quality;


TRUNCATE TABLE air_quality;







INSERT INTO air_quality (reading_date, hour, station, aqi)
SELECT
    STR_TO_DATE(SUBSTRING_INDEX(`Date,Hour,Station,AQI`, ',', 1), '%Y-%m-%d'),
    CAST(SUBSTRING_INDEX(SUBSTRING_INDEX(`Date,Hour,Station,AQI`, ',', 2), ',', -1) AS UNSIGNED),
    SUBSTRING_INDEX(SUBSTRING_INDEX(`Date,Hour,Station,AQI`, ',', 3), ',', -1),
    CAST(SUBSTRING_INDEX(`Date,Hour,Station,AQI`, ',', -1) AS DECIMAL(6,2))
FROM bengaluru_combined_aqi;


SELECT COUNT(*) AS Total_Records
FROM air_quality;

SELECT
    station,
    COUNT(*) AS Total_Records
FROM air_quality
GROUP BY station;




SELECT
    station,
    COUNT(aqi) AS Total_Readings,
    ROUND(AVG(aqi), 2) AS Average_AQI,
    MIN(aqi) AS Minimum_AQI,
    MAX(aqi) AS Maximum_AQI
FROM air_quality
GROUP BY station;



SELECT
    station,
    CASE
        WHEN aqi <= 50 THEN 'Good'
        WHEN aqi <= 100 THEN 'Satisfactory'
        WHEN aqi <= 200 THEN 'Moderate'
        WHEN aqi <= 300 THEN 'Poor'
        WHEN aqi <= 400 THEN 'Very Poor'
        ELSE 'Severe'
    END AS AQI_Category,
    COUNT(*) AS Total_Readings
FROM air_quality
GROUP BY station, AQI_Category
ORDER BY station, Total_Readings DESC;



SELECT
    station,
    DATE_FORMAT(reading_date, '%Y-%m') AS Month,
    ROUND(AVG(aqi), 2) AS Average_AQI,
    COUNT(*) AS Total_Readings
FROM air_quality
GROUP BY station, DATE_FORMAT(reading_date, '%Y-%m')
ORDER BY Month, station;


SELECT
    station,
    DATE_FORMAT(reading_date, '%Y-%m') AS Month,
    ROUND(AVG(aqi), 2) AS Average_AQI
FROM air_quality
GROUP BY station, DATE_FORMAT(reading_date, '%Y-%m')
ORDER BY station, Average_AQI DESC;



WITH monthly AS (
    SELECT
        station,
        DATE_FORMAT(reading_date, '%Y-%m') AS Month,
        ROUND(AVG(aqi), 2) AS Average_AQI
    FROM air_quality
    GROUP BY station, DATE_FORMAT(reading_date, '%Y-%m')
),
ranked AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY station
            ORDER BY Average_AQI DESC
        ) AS rn
    FROM monthly
)
SELECT station, Month, Average_AQI
FROM ranked
WHERE rn = 1;


SELECT
    station,
    DATE_FORMAT(reading_date, '%Y-%m') AS Month,
    ROUND(AVG(aqi), 2) AS Average_AQI
FROM air_quality
GROUP BY station, DATE_FORMAT(reading_date, '%Y-%m')
ORDER BY station, Average_AQI ASC;



SELECT
    station,
    YEAR(reading_date) AS Year,
    ROUND(AVG(aqi), 2) AS Average_AQI,
    COUNT(*) AS Total_Readings
FROM air_quality
GROUP BY station, YEAR(reading_date)
ORDER BY Year, station;



SELECT
    station,
    hour,
    ROUND(AVG(aqi), 2) AS Average_AQI,
    COUNT(*) AS Total_Readings
FROM air_quality
GROUP BY station, hour
ORDER BY station, hour;



WITH ranked_aqi AS (
    SELECT
        station,
        reading_date,
        hour,
        aqi,
        ROW_NUMBER() OVER (
            PARTITION BY station
            ORDER BY aqi DESC, reading_date, hour
        ) AS highest_rank,
        ROW_NUMBER() OVER (
            PARTITION BY station
            ORDER BY aqi ASC, reading_date, hour
        ) AS lowest_rank
    FROM air_quality
)
SELECT
    station,
    reading_date,
    hour,
    aqi,
    CASE
        WHEN highest_rank = 1 THEN 'Highest AQI'
        WHEN lowest_rank = 1 THEN 'Lowest AQI'
    END AS AQI_Type
FROM ranked_aqi
WHERE highest_rank = 1 OR lowest_rank = 1
ORDER BY station, AQI_Type;




SELECT
    station,
    ROUND(AVG(aqi), 2) AS Average_AQI,
    ROUND(MIN(aqi), 2) AS Minimum_AQI,
    ROUND(MAX(aqi), 2) AS Maximum_AQI,
    COUNT(*) AS Total_Readings
FROM air_quality
GROUP BY station
ORDER BY Average_AQI DESC;



SELECT
    reading_date,
    hour,
    station,
    COUNT(*) AS Duplicate_Count
FROM air_quality
GROUP BY reading_date, hour, station
HAVING COUNT(*) > 1;




SELECT
    station,
    MIN(reading_date) AS First_Reading_Date,
    MAX(reading_date) AS Last_Reading_Date,
    COUNT(DISTINCT reading_date) AS Total_Days,
    COUNT(*) AS Total_Readings
FROM air_quality
GROUP BY station
ORDER BY station;



WITH RECURSIVE date_calendar AS (
    SELECT MIN(reading_date) AS calendar_date
    FROM air_quality

    UNION ALL

    SELECT DATE_ADD(calendar_date, INTERVAL 1 DAY)
    FROM date_calendar
    WHERE calendar_date < (
        SELECT MAX(reading_date) FROM air_quality
    )
),
station_dates AS (
    SELECT DISTINCT station
    FROM air_quality
)
SELECT
    s.station,
    COUNT(*) AS Expected_Days,
    COUNT(a.reading_date) AS Days_With_Readings,
    COUNT(*) - COUNT(a.reading_date) AS Missing_Days
FROM station_dates s
CROSS JOIN date_calendar d
LEFT JOIN (
    SELECT DISTINCT station, reading_date
    FROM air_quality
) a
    ON a.station = s.station
    AND a.reading_date = d.calendar_date
GROUP BY s.station
ORDER BY s.station;





WITH daily_readings AS (
    SELECT
        station,
        reading_date,
        COUNT(*) AS Hourly_Readings
    FROM air_quality
    GROUP BY station, reading_date
)
SELECT
    station,
    COUNT(*) AS Total_Days,
    SUM(CASE WHEN Hourly_Readings = 24 THEN 1 ELSE 0 END)
        AS Complete_Days,
    SUM(CASE WHEN Hourly_Readings < 24 THEN 1 ELSE 0 END)
        AS Incomplete_Days,
    ROUND(AVG(Hourly_Readings), 2) AS Average_Hours_Per_Day
FROM daily_readings
GROUP BY station
ORDER BY station;




SELECT
    station,
    COUNT(*) AS Extreme_Readings,
    MIN(reading_date) AS First_Occurrence,
    MAX(reading_date) AS Last_Occurrence
FROM air_quality
WHERE aqi = 500
GROUP BY station
ORDER BY Extreme_Readings DESC;




SELECT
    station,
    YEAR(reading_date) AS Year,
    CASE
        WHEN aqi <= 50 THEN 'Good'
        WHEN aqi <= 100 THEN 'Satisfactory'
        WHEN aqi <= 200 THEN 'Moderate'
        WHEN aqi <= 300 THEN 'Poor'
        WHEN aqi <= 400 THEN 'Very Poor'
        ELSE 'Severe'
    END AS AQI_Category,
    COUNT(*) AS Total_Readings
FROM air_quality
GROUP BY
    station,
    YEAR(reading_date),
    AQI_Category
ORDER BY
    Year,
    station,
    Total_Readings DESC;
    
    
    
SELECT
    station,
    DAYNAME(reading_date) AS Day_Name,
    ROUND(AVG(aqi), 2) AS Average_AQI,
    COUNT(*) AS Total_Readings
FROM air_quality
GROUP BY
    station,
    DAYOFWEEK(reading_date),
    DAYNAME(reading_date)
ORDER BY
    station,
    DAYOFWEEK(reading_date);
    
    
    
    
SELECT
    station,
    CASE
        WHEN hour BETWEEN 6 AND 11 THEN 'Morning'
        WHEN hour BETWEEN 12 AND 17 THEN 'Afternoon'
        WHEN hour BETWEEN 18 AND 23 THEN 'Evening'
        ELSE 'Night'
    END AS Time_Period,
    ROUND(AVG(aqi), 2) AS Average_AQI,
    COUNT(*) AS Total_Readings
FROM air_quality
GROUP BY
    station,
    Time_Period
ORDER BY
    station,
    FIELD(Time_Period, 'Morning', 'Afternoon', 'Evening', 'Night');
    
    
    
    
SELECT
    station,
    reading_date,
    hour,
    aqi
FROM air_quality
ORDER BY aqi DESC, reading_date
LIMIT 10;



SELECT
    station,
    reading_date,
    hour,
    aqi
FROM air_quality
ORDER BY aqi ASC, reading_date
LIMIT 10;

USE bengaluru_air_quality;










