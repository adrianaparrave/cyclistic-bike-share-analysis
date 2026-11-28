SELECT
    member_casual,
    AVG(
        6371 * 2 * ASIN(
            SQRT(
                POWER(SIN(RADIANS(end_lat - start_lat) / 2), 2) +
                COS(RADIANS(start_lat)) *
                COS(RADIANS(end_lat)) *
                POWER(SIN(RADIANS(end_lng - start_lng) / 2), 2)
            )
        )
    ) AS average_distance_km
FROM dbo.bike_rides
WHERE start_lat IS NOT NULL
  AND start_lng IS NOT NULL
  AND end_lat IS NOT NULL
  AND end_lng IS NOT NULL
GROUP BY member_casual
ORDER BY member_casual;