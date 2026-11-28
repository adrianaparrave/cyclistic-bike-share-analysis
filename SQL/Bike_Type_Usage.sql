SELECT 
    rideable_type,
    COUNT(*) AS number_of_rides
FROM dbo.bike_rides
GROUP BY rideable_type
ORDER BY number_of_rides ASC;