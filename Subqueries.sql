-- Independent Subquery - Scalar Subquery
-- Find the movie with highest profit(vs order by)
SELECT 
    *
FROM
    movies
WHERE
    (budget - gross) = (SELECT 
            MAX(budget - gross)
        FROM
            movies);
            
SELECT 
    *
FROM
    movies
ORDER BY (budget - gross) DESC
LIMIT 1;
        
-- Find how many movies have a rating > the avg of all the movie ratings
-- (Find the count of above average movies)
SELECT 
    COUNT(*)
FROM
    movies
WHERE
    score > (SELECT 
            AVG(score)
        FROM
            movies);

-- Find the highest rated movie of 2000
SELECT 
    *
FROM
    movies
WHERE
    year = 2000
        AND score = (SELECT 
            MAX(score)
        FROM
            movies
        WHERE
            year = 2000);
            
-- Find the highest rated movie among all movies whose number of votes are >
-- the dataset avg votes
SELECT 
    *
FROM
    movies
WHERE
    score = (SELECT 
            MAX(score)
        FROM
            movies
        WHERE
            votes > (SELECT 
                    ROUND(AVG(votes), 0) AS avg_vots
                FROM
                    movies));
                    

-- Independent Subquery - Row Subquery(One Col Multi Rows)                    
-- Find all users who never ordered
SELECT 
    *
FROM
    users
WHERE
    user_id NOT IN (SELECT DISTINCT
            user_id
        FROM
            orders);
            
-- Find all the movies made by top 3 directors(in terms of total gross income)
with top_director as (select director from movies
group by director 
order by sum(gross) desc 
limit 3)

select * from movies
where director in (select * from top_director);

-- Find all movies of all those actors whose filmography's avg rating > 8.5(take
-- 25000 votes as cutoff)
                    
SELECT 
    *
FROM
    movies
WHERE
    star IN (SELECT 
            star
        FROM
            movies
        WHERE
            votes > 25000
        GROUP BY star
        HAVING AVG(score) > 8.5);


-- Independent Subquery - Table Subquery(Multi Col Multi Row)
--  Find the most profitable movie of each year
SELECT 
    *
FROM
    movies
WHERE
    (year , gross - budget) IN (SELECT 
            year, MAX(gross - budget)
        FROM
            movies
        GROUP BY year);


-- Find the highest rated movie of each genre votes cutoff of 25000
SELECT 
    *
FROM
    movies
WHERE
    (genre , score) IN (SELECT 
            genre, MAX(score)
        FROM
            movies
        WHERE
            votes > 25000
        GROUP BY genre)
        AND votes > 25000;
        
-- Find the highest grossing movies of top 5 actor/director combo in terms of
-- total gross income

with top_due as (
select star,director,max(gross)
from movies
group by star,director
order by sum(gross) desc 
limit 5 ) 

select * from movies
where (star,director,gross) in (select * from top_due);

-- Correlated Subquery

-- Find all the movies that have a rating higher than the average
-- rating of movies in the same genre
SELECT 
    *
FROM
    movies m1
WHERE
    score > (SELECT 
            AVG(score)
        FROM
            movies m2
        WHERE
            m1.genre = m2.genre);

-- Find the favorite food of each customer.

with fav_food as (
	select t2.user_id,name,f_name,count(*) as frequency from users t1 
	join orders t2 on t1.user_id = t2.user_id
	join order_details t3 on t2.order_id = t3.order_id
	join food t4 on t3.f_id = t4.f_id
	group by t2.user_id , t3.f_id,name,f_name
)

select * from fav_food f1
where frequency = (select max(frequency) from fav_food f2 
where f1.user_id = f2.user_id);

-- Usage with SELECT
-- Get the percentage of votes for each movie compared to the total number of
-- votes.

SELECT 
    name,
    (votes / (SELECT 
            SUM(votes)
        FROM
            movies)) * 100
FROM
    movies;
    
-- Display all movie names ,genre, score and avg(score) of genre

SELECT 
    name,
    genre,
    score,
    (SELECT 
            AVG(score)
        FROM
            movies m2
        WHERE
            m2.genre = m1.genre)
FROM
    movies m1;
    
-- Usage with FROM
-- Display average rating of all the restaurants

SELECT 
    r_name, avg_rating
FROM
    (SELECT 
        r_id, AVG(restaurant_rating) AS avg_rating
    FROM
        orders
    GROUP BY r_id) t1
        JOIN
    restaurants t2 ON t1.r_id = t2.r_id;
    
-- Usage with HAVING
-- Find genres having avg score > avg score of all the movies    

SELECT 
    genre, AVG(score)
FROM
    movies
GROUP BY genre
HAVING AVG(score) > (SELECT 
        AVG(score)
    FROM
        movies);
        
        
-- Subquery In INSERT
-- Populate a already created loyal_customers table with records of only
-- those customers who have ordered food more than 3 times
CREATE TABLE loyal_user (
    user_id INT,
    name VARCHAR(50),
    money INT
);

INSERT INTO loyal_user (user_id, name)
SELECT 
    t1.user_id,
    name
FROM orders t1
JOIN users t2 
    ON t1.user_id = t2.user_id
GROUP BY t1.user_id, name
HAVING COUNT(*) > 3;

-- Subquery in UPDATE
-- Populate the money col of loyal_cutomer table using the orders table.
-- Provide a 10% app money to all customers based on their order value.
UPDATE loyal_user lu 
SET 
    money = (SELECT 
            SUM(o.amount) * 0.10
        FROM
            orders o
        WHERE
            o.user_id = lu.user_id);

 
-- Subquery in DELETE
-- Delete all the customers record who have never ordered.

DELETE FROM users
WHERE user_id IN (
    SELECT user_id
    FROM (
        SELECT user_id
        FROM users
        WHERE user_id NOT IN (
            SELECT DISTINCT user_id
            FROM orders
        )
    ) AS temp
);