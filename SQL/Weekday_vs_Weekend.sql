SELECT
    member_casual,
    CASE
        WHEN DATENAME(WEEKDAY, started_at) IN ('Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday')
            THEN 'Weekday'
        ELSE 'Weekend'
    END AS day_type,
    COUNT(*) AS number_of_rides
FROM dbo.bike_rides
GROUP BY
    member_casual,
    CASE
        WHEN DATENAME(WEEKDAY, started_at) IN ('Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday')
            THEN 'Weekday'
        ELSE 'Weekend'
    END
ORDER BY member_casual, number_of_rides ASC;