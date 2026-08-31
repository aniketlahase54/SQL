-- 🚗 Car Dataset — Q1–25
-- Display the total number of cars in the dataset.
SELECT 
    COUNT(*)
FROM
    car_info;
    
-- Find the average price of all cars.
SELECT 
    AVG(price)
FROM
    car_info;
    
-- Find the maximum price of a car.
SELECT 
    MAX(price)
FROM
    car_info;
    
-- Find the minimum price of a car.
SELECT 
    MIN(price)
FROM
    car_info;

-- Find the average mileage of all cars.
SELECT 
    AVG(Mileage_kmpl)
FROM
    car_info;
    
-- Find the average price for each car brand using GROUP BY.
SELECT 
    Brand, AVG(price)
FROM
    car_info
GROUP BY Brand;
-- Display the number of cars available for each brand.
SELECT 
    Brand, COUNT(*)
FROM
    car_info
GROUP BY Brand;

-- Find the average horsepower for each brand.
SELECT 
    Brand, AVG(Horsepower)
FROM
    car_info
GROUP BY Brand;

-- Find the maximum engine CC for each brand.
SELECT 
    Brand, MIN(Engine_CC)
FROM
    car_info
GROUP BY Brand;

-- Find the minimum mileage for each brand.
SELECT 
    Brand, MIN(Mileage_kmpl)
FROM
    car_info
GROUP BY Brand;

-- Display brands having more than 50,000 cars.
SELECT 
    Brand, COUNT(*)
FROM
    car_info
GROUP BY Brand
HAVING COUNT(*) > 50000;

-- Display brands whose average price is greater than 10,00,000.
SELECT 
    Brand, AVG(price)
FROM
    car_info
GROUP BY Brand
HAVING AVG(price) > 1000000;

-- Find the top 10 brands by average car price.
SELECT 
    Brand, AVG(price)
FROM
    car_info
GROUP BY Brand
ORDER BY AVG(price) DESC
LIMIT 10;

-- Find the 5 brands having the highest average horsepower.
SELECT 
    Brand, MAX(Horsepower)
FROM
    car_info
GROUP BY Brand
ORDER BY MAX(Horsepower) DESC
LIMIT 5;

-- Display the 10 most expensive cars using ORDER BY DESC and LIMIT.
SELECT 
    *
FROM
    car_info
ORDER BY Price DESC
LIMIT 10;

-- Display the 10 cheapest cars using ORDER BY ASC and LIMIT.
SELECT 
    *
FROM
    car_info
ORDER BY Price 
LIMIT 10;

-- Find the average price for each car model.
SELECT 
    Model, AVG(price)
FROM
    car_info
GROUP BY Model;

-- Display car models having more than 20,000 cars.
SELECT 
    Model, COUNT(*)
FROM
    car_info
GROUP BY Model
HAVING COUNT(*) > 20000;

-- Find the average mileage for each car model, sorted from highest to lowest.
SELECT 
    Model, AVG(Mileage_Kmpl)
FROM
    car_info
GROUP BY Model
ORDER BY AVG(Mileage_Kmpl) DESC;

-- Find the average engine CC for each brand, sorted in ascending order.
SELECT 
    Brand, AVG(Engine_CC)
FROM
    car_info
GROUP BY Brand
ORDER BY AVG(Engine_CC);

-- Find the total price of cars for each brand using SUM().
SELECT 
    Brand, SUM(price)
FROM
    car_info
GROUP BY Brand;

-- Find brands where the total car price is greater than 50 crore.
SELECT 
    Brand, SUM(price)
FROM
    car_info
GROUP BY Brand
HAVING SUM(price) > 50000000;

-- Find the average horsepower and average mileage for each brand.
SELECT 
    Brand, AVG(Horsepower), AVG(Mileage_kmpl)
FROM
    car_info
GROUP BY Brand;

-- Find the top 5 brands with the highest total number of cars.
SELECT 
    Brand, SUM(price)
FROM
    car_info
GROUP BY Brand
ORDER BY SUM(price) DESC
LIMIT 5;

-- Find the brand with the highest average price, returning only the top result.
SELECT 
    Brand, AVG(price)
FROM
    car_info
GROUP BY Brand
ORDER BY AVG(price) DESC
LIMIT 5;

-- 🎬 Movie Dataset — Q26–50
-- Display the total number of movies.
SELECT 
    COUNT(*)
FROM
    movies;

-- Find the average movie rating.
SELECT 
    AVG(score)
FROM
    movies;
    
-- Find the highest movie rating.
SELECT 
    MAX(score)
FROM
    movies;

-- Find the lowest movie rating.
SELECT 
    MIN(score)
FROM
    movies;
    
-- Find the total number of movies for each genre.
SELECT 
    genre, COUNT(*)
FROM
    movies
GROUP BY genre;

-- Find the average rating for each genre.
SELECT 
    genre, AVG(score)
FROM
    movies
GROUP BY genre;

-- Find the maximum rating for each genre.
SELECT 
    genre, MAX(score)
FROM
    movies
GROUP BY genre;

-- Find the minimum rating for each genre.
SELECT 
    genre, MIN(score)
FROM
    movies
GROUP BY genre;

-- Display genres having more than 150 movies.
SELECT 
    genre, COUNT(*)
FROM
    movies
GROUP BY genre
HAVING COUNT(*) > 150;

-- Display genres having an average rating greater than 7.
SELECT 
    genre, AVG(score)
FROM
    movies
GROUP BY genre
HAVING AVG(score) > 7;

-- Find the top 5 genres by average rating.
SELECT 
    genre, AVG(score)
FROM
    movies
GROUP BY genre
ORDER BY AVG(score) DESC
LIMIT 5;

-- Find the top 10 highest-score movies.
SELECT 
    *
FROM
    movies
ORDER BY score DESC
LIMIT 10;

-- Find the 10 lowest-rated movies.
SELECT 
    *
FROM
    movies
ORDER BY score 
LIMIT 10;

-- Find the average rating for each year.
SELECT 
    year, AVG(score)
FROM
    movies
GROUP BY year;

-- Display years having more than 150 movies.
SELECT 
    year, COUNT(*)
FROM
    movies
GROUP BY year
HAVING COUNT(*) > 150;

-- Find the top 10 years with the highest average movie rating.
SELECT 
    year, AVG(score)
FROM
    movies
GROUP BY year
ORDER BY AVG(score) DESC
LIMIT 10;