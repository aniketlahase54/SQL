-- Create a view containing name, genre, year, and score for all movies.
CREATE VIEW info AS
    SELECT 
        name, genre, year, score
    FROM
        movies;
        
-- Create a view containing only movies with score > 8.
CREATE VIEW score AS
    SELECT 
        *
    FROM
        movies
    WHERE
        score > 8;
        
-- Create a view containing movies released after 2010.
CREATE VIEW after_20 AS
    SELECT 
        *
    FROM
        movies
    WHERE
        year > 1980;
        
-- Create a view containing name, director, gross for movies with gross > 100000000.
CREATE VIEW high AS
    SELECT 
        name, director, gross
    FROM
        movies
    WHERE
        gross > 100000000;
        
-- Create a view containing movies with rating = 'R'.
CREATE VIEW rating AS
    SELECT 
        *
    FROM
        movies
    WHERE
        rating = 'R';
        
-- Create a view showing director and the number of movies directed by each director.
CREATE VIEW director AS
    SELECT 
        director, COUNT(name) AS name
    FROM
        movies
    GROUP BY director;
    
-- Create a view showing each genre and its average score.
CREATE VIEW genre_average_score AS
    SELECT 
        genre, ROUND(AVG(score), 0)
    FROM
        movies
    GROUP BY genre;
    
-- Create a view showing each year and the total gross for that year.
CREATE VIEW total AS
    SELECT 
        year, SUM(gross) AS total
    FROM
        movies
    GROUP BY year;
    
-- Create a view containing the top-rated movies with score >= 9.
CREATE VIEW top_reted AS
    SELECT 
        *
    FROM
        movies
    WHERE
        score >= 9;

-- Create a view containing movies where budget > gross.
CREATE VIEW mass AS
    SELECT 
        *
    FROM
        movies
    WHERE
        budget > gross;

-- Create a view showing name, director, score, and votes for movies having more than 1,000,000 votes.
CREATE VIEW top_votes AS
    SELECT 
        name, director, score, votes
    FROM
        movies
    WHERE
        votes > 1000000;

-- Create a view showing each director and their highest movie score.
CREATE VIEW high_score AS
    SELECT 
        director, MAX(score)
    FROM
        movies
    GROUP BY director;
    
-- Create a view showing each genre and its highest gross.
CREATE VIEW high_gross AS
    SELECT 
        genre, MAX(gross)
    FROM
        movies
    GROUP BY genre;
    
-- Create a view containing movies with score > 8 and votes > 500000.
CREATE VIEW score_votes AS
    SELECT 
        *
    FROM
        movies
    WHERE
        score > 8 AND votes > 500000;
        
-- Create a view that calculates profit as gross - budget and displays name, budget, gross, and profit
CREATE VIEW profit AS
    SELECT 
        name, budget, gross, (gross - budget) AS profit
    FROM
        movies;
