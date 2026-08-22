SELECT *
FROM public.ola
WHERE "Booking_Status" = 'Success';
-- Find the average ride distance for each vehicle type:
SELECT "Vehicle_Type",
       AVG("Ride_Distance") AS avg_distance
FROM ola
GROUP BY "Vehicle_Type";

SELECT COUNT(*) AS total_customer_cancellations
FROM ola
WHERE "Booking_Status" = 'Canceled by Customer';
SELECT "Customer_ID",
       COUNT("Booking_ID") AS total_rides
FROM ola
GROUP BY "Customer_ID"
ORDER BY total_rides DESC
LIMIT 5;

SELECT DISTINCT "Canceled_Rides_by_Driver"
FROM ola;
SELECT COUNT(*) AS total_driver_cancellations
FROM ola
WHERE "Canceled_Rides_by_Driver" = 'Personal & Car related issue';
-- 3. Get the total number of cancelled rides by customers
SELECT COUNT(*) AS total_customer_cancellations
FROM ola
WHERE "Booking_Status" = 'Canceled by Customer';


-- 4. List the top 5 customers who booked the highest number of rides
SELECT "Customer_ID",
       COUNT("Booking_ID") AS total_rides
FROM ola
GROUP BY "Customer_ID"
ORDER BY total_rides DESC
LIMIT 5;


-- 5. Get the number of rides cancelled by drivers due to personal and car-related issues
SELECT COUNT(*) AS total_driver_cancellations
FROM ola
WHERE "Canceled_Rides_by_Driver" = 'Personal & Car related issue';


-- 6. Find the maximum and minimum driver ratings for Prime Sedan bookings
SELECT MAX("Driver_Ratings") AS max_rating,
       MIN("Driver_Ratings") AS min_rating
FROM ola
WHERE "Vehicle_Type" = 'Prime Sedan';


-- 7. Retrieve all rides where payment was made using UPI
SELECT *
FROM ola
WHERE "Payment_Method" = 'UPI';


-- 8. Find the average customer rating per vehicle type
SELECT "Vehicle_Type",
       AVG("Customer_Rating") AS avg_customer_rating
FROM ola
GROUP BY "Vehicle_Type";


-- 9. Calculate the total booking value of rides completed successfully
SELECT SUM("Booking_Value") AS total_successful_value
FROM ola
WHERE "Booking_Status" = 'Success';


-- 10. List all incomplete rides along with the reason
SELECT "Booking_ID",
       "Incomplete_Rides_Reason"
FROM ola
WHERE "Incomplete_Rides" = 'Yes';
