/* End station preferences - Top 10 for each member type */

WITH RankedStations AS (
    SELECT
        member_casual,
        end_station_name,
        COUNT(*) AS ride_count,
        ROW_NUMBER() OVER (
            PARTITION BY member_casual
            ORDER BY COUNT(*) DESC
        ) AS station_rank
    FROM dbo.bike_rides
    WHERE end_station_name IS NOT NULL
    GROUP BY
        member_casual,
        end_station_name
)
SELECT
    member_casual,
    end_station_name,
    ride_count,
    station_rank
FROM RankedStations
WHERE station_rank <= 10
ORDER BY
    member_casual,
    station_rank;