SELECT 
    AVG(
        CASE 
            WHEN ride_length < 1 
                THEN ride_length * 24 * 60
            ELSE ride_length
        END
    ) AS average_ride_length_minutes
FROM dbo.bike_rides
WHERE ride_length >= 0;