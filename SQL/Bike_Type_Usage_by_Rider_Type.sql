/*Does bike preference differ between casual and annual members?*/

SELECT 
    member_casual,
    rideable_type,
    COUNT(*) AS number_of_rides,
    CAST(
        COUNT(*) * 100.0 / 
        SUM(COUNT(*)) OVER (PARTITION BY member_casual)
        AS DECIMAL(5,2)
    ) AS percentage
FROM dbo.bike_rides
GROUP BY member_casual, rideable_type
ORDER BY member_casual, number_of_rides DESC;