--------------------------------CTE------------------------------------------------------------------------
--1. Select ride status ride_id, driver_name,fare_amount from rides_week1 with ride_status  completed
WITH completed_rides AS(
	SELECT ride_status,ride_id, driver_name,fare_amount
	FROM rides_week1
	WHERE ride_status = 'completed'
)
SELECT *
FROM completed_rides;             -- no need to use coma when using fromm as well as mention each details that needs to be printed inside the with table whch is also a temp tale

--- view vs mateerialized view differnces one is in execution only where as another one can exist untill the talble is refreshed--

CREATE MATERIALIZED VIEW dirver_earning_summary AS
SELECT 
	driver_name, 
	SUM(fare_amount) AS total_earnings
	FROM rides_week1
	WHERE ride_status ='completed'
	GROUP BY driver_name

-- this querry will re-make the materialized view from start with the exact defination but with update	
REFRESH MATERIALIZED VIEW 
dirver_earning_summary

SELECT *
FROM dirver_earning_summary;

--- Window function--

SELECT 
	driver_name, 
	fare_amount,
	SUM(fare_amount) OVER(
	PARTITION BY
	driver_name
	) AS driver_total
FROM rides_week1;
	

--- Moving Average----
SELECT 
	ride_id,
	fare_amount,

	AVG(fare_amount) OVER(ORDER BY ride_id
		ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS moving_average

FROM rides_week1
WHERE ride_status = 'completed'
ORDER BY ride_id;
