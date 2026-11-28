/*End of the ride time preference by type of member*/


SELECT 
    member_casual,
    CASE
        WHEN DATEPART(HOUR, ended_at) BETWEEN 4 AND 11 THEN 'Morning'
        WHEN DATEPART(HOUR, ended_at) BETWEEN 12 AND 17 THEN 'Afternoon'
        WHEN DATEPART(HOUR, ended_at) BETWEEN 18 AND 23 
             OR DATEPART(HOUR, ended_at) BETWEEN 0 AND 3 THEN 'Evening/Night'
    END AS time_of_day,
    COUNT(*) AS number_of_rides
FROM dbo.bike_rides
GROUP BY 
    member_casual,
    CASE
        WHEN DATEPART(HOUR, ended_at) BETWEEN 4 AND 11 THEN 'Morning'
        WHEN DATEPART(HOUR, ended_at) BETWEEN 12 AND 17 THEN 'Afternoon'
        WHEN DATEPART(HOUR, ended_at) BETWEEN 18 AND 23 
             OR DATEPART(HOUR, ended_at) BETWEEN 0 AND 3 THEN 'Evening/Night'
    END
ORDER BY member_casual, number_of_rides ASC;