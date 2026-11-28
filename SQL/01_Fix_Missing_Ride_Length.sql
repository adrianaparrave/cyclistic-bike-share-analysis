/*fix ride_length null values*/

UPDATE dbo.bike_rides
SET ride_length = DATEDIFF(MINUTE, started_at, ended_at)
WHERE ride_length IS NULL;
