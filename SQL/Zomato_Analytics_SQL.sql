create database Zomato;
use Zomato;

--  Numbers of Resturants based on City and Country.
SELECT
    CountryName, City, COUNT(RestaurantID) AS Number_of_Restaurants
FROM Zomato_Dataset
GROUP BY CountryName, City
ORDER BY CountryName, Number_of_Restaurants DESC;


-- Numbers of Resturants opening based on Year , Quarter , Month

SELECT
    YEAR(STR_TO_DATE(OpeningDate,'%d-%b-%Y')) AS Opening_Year,
    CONCAT('Q', QUARTER(STR_TO_DATE(OpeningDate,'%d-%b-%Y'))) AS Opening_Quarter,
    MONTHNAME(STR_TO_DATE(OpeningDate,'%d-%b-%Y')) AS Opening_Month,
    COUNT(RestaurantID) AS Number_of_Restaurants
FROM zomato_dataset
GROUP BY
    YEAR(STR_TO_DATE(OpeningDate,'%d-%b-%Y')),
    CONCAT('Q', QUARTER(STR_TO_DATE(OpeningDate,'%d-%b-%Y'))),
    MONTHNAME(STR_TO_DATE(OpeningDate,'%d-%b-%Y'))
ORDER BY
    Opening_Year,
    Opening_Quarter,
    STR_TO_DATE(CONCAT('01-', Opening_Month, '-2000'), '%d-%M-%Y');
    
    
-- Count of Resturants based on Average Ratings

SELECT rating,count(*) as `Average Restaurants`
FROM zomato_dataset
GROUP BY rating
ORDER BY rating;  


-- Create buckets based on Average Price of reasonable size and find out how many resturants falls in each buckets

SELECT RestaurantID,currency,average_cost_for_two,concat('$', round(average_cost_for_two/usd_rate,2)) as Average_cost_usd
from zomato_dataset;


-- Percentage of Resturants based on "Has_Table_booking"

SELECT
    Has_Table_booking,
    COUNT(RestaurantID) AS Number_of_Restaurants,
    ROUND(
        COUNT(RestaurantID) * 100.0 /
        (SELECT COUNT(*) FROM zomato_dataset),
        2
    ) AS Percentage
FROM zomato_dataset
GROUP BY Has_Table_booking;


-- Percentage of Resturants based on "Has_Online_delivery"
SELECT
    Has_Online_delivery,
    COUNT(RestaurantID) AS Number_of_Restaurants,
    ROUND(
        COUNT(RestaurantID) * 100.0 / (SELECT COUNT(*) FROM Zomato_Dataset),
        2
    ) AS Percentage
FROM Zomato_Dataset
GROUP BY Has_Online_delivery;



SELECT
    CASE
        WHEN Average_Cost_for_two BETWEEN 0 AND 500 THEN '0 - 500'
        WHEN Average_Cost_for_two BETWEEN 501 AND 1000 THEN '501 - 1000'
        WHEN Average_Cost_for_two BETWEEN 1001 AND 2000 THEN '1001 - 2000'
        WHEN Average_Cost_for_two BETWEEN 2001 AND 3000 THEN '2001 - 3000'
        WHEN Average_Cost_for_two > 3000 THEN 'Above 3000'
    END AS Price_Bucket,
    COUNT(RestaurantID) AS Number_of_Restaurants
FROM Zomato_Dataset
GROUP BY Price_Bucket
ORDER BY
    MIN(Average_Cost_for_two);
