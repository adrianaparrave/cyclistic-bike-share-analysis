
/*count how many rows*/
SELECT COUNT(*) AS total_rows
FROM bike_rides;
/*Are there any duplicate ride IDs?*/
SELECT
    ride_id,
    COUNT(*) AS occurrences
FROM bike_rides
GROUP BY ride_id
HAVING COUNT(*) > 1;
/*Checking for Null Values*/
/*-------------------------------*/
/*Determine Missing Values*/

SELECT
    SUM(CASE WHEN ride_id IS NULL OR ride_id = '' THEN 1 ELSE 0 END) AS missing_ride_id,
    SUM(CASE WHEN started_at IS NULL THEN 1 ELSE 0 END) AS missing_started_at,
    SUM(CASE WHEN ended_at IS NULL THEN 1 ELSE 0 END) AS missing_ended_at,
    SUM(CASE WHEN rideable_type IS NULL OR rideable_type = '' THEN 1 ELSE 0 END) AS missing_rideable_type,
    SUM(CASE WHEN member_casual IS NULL OR member_casual = '' THEN 1 ELSE 0 END) AS missing_member_casual,
    SUM(CASE WHEN start_station_name IS NULL OR start_station_name = '' THEN 1 ELSE 0 END) AS missing_start_station_name,
    SUM(CASE WHEN start_station_id IS NULL OR start_station_id = '' THEN 1 ELSE 0 END) AS missing_start_station_id,
    SUM(CASE WHEN end_station_name IS NULL OR end_station_name = '' THEN 1 ELSE 0 END) AS missing_end_station_name,
    SUM(CASE WHEN end_station_id IS NULL OR end_station_id = '' THEN 1 ELSE 0 END) AS missing_end_station_id,
    SUM(CASE WHEN start_lat IS NULL THEN 1 ELSE 0 END) AS missing_start_lat,
    SUM(CASE WHEN start_lng IS NULL THEN 1 ELSE 0 END) AS missing_start_lng,
    SUM(CASE WHEN end_lat IS NULL THEN 1 ELSE 0 END) AS missing_end_lat,
    SUM(CASE WHEN end_lng IS NULL THEN 1 ELSE 0 END) AS missing_end_lng
FROM bike_rides;

/*Is every started_at before ended_at?*/
SELECT *
FROM bike_rides
WHERE started_at > ended_at;

/*. Are there unexpected values?

For categorical columns like:

rideable_type
member_casual*/
SELECT DISTINCT rideable_type
FROM bike_rides;

SELECT DISTINCT member_casual
FROM bike_rides;
/*Do coordinates look valid?*/ /*we ask about impossible coordinates*/
SELECT *  
FROM bike_rides
WHERE start_lat NOT BETWEEN -90 AND 90
   OR end_lat NOT BETWEEN -90 AND 90;

/*Do station IDs match station names consistently? */

           /*Start station IDs vs. names*/
           SELECT
           start_station_id,
           COUNT(DISTINCT start_station_name) AS distinct_station_names
           FROM dbo.bike_rides
           WHERE start_station_id IS NOT NULL
           AND start_station_name IS NOT NULL
           GROUP BY start_station_id
           HAVING COUNT(DISTINCT start_station_name) > 1
           ORDER BY distinct_station_names DESC, start_station_id;

           /*End station IDs vs. names*/
           SELECT
          end_station_id,
          COUNT(DISTINCT end_station_name) AS distinct_station_names
          FROM dbo.bike_rides
          WHERE end_station_id IS NOT NULL
          AND end_station_name IS NOT NULL
          GROUP BY end_station_id
          HAVING COUNT(DISTINCT end_station_name) > 1
          ORDER BY distinct_station_names DESC, end_station_id;
/*Basic descriptive statistics*/

         /* minimum ride length */
         SELECT MIN(ride_length) AS minimum_ride_length
         FROM dbo.bike_rides;
         /* maximum ride length */
         SELECT 
         MAX(ride_length) AS maximum_ride_length
         FROM dbo.bike_rides;
         /*average ride length*/
         SELECT
         AVG(ride_length) AS average_ride_length
         FROM dbo.bike_rides;
