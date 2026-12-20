-- (Assignment 5 workshoppppppp)

use joins;

-- 1-Display all movies
select * from movies;

-- 2- Display all movie ratings.
select rating from ratings;


-- 3- Display all movie IDs that appear in the ratings table.
SELECT movie_id
FROM Ratings;


-- 4- Display movie titles along with their ratings.
SELECT
    m.title,
    r.rating
FROM Movies AS m
INNER JOIN Ratings AS r
ON m.movie_id = r.movie_id;


-- 5- Display movie titles and their budgets for movies that have ratings.
SELECT
    m.title,
    m.budget
FROM Movies AS m
INNER JOIN Ratings AS r
ON m.movie_id = r.movie_id;


-- 6- Display movies that appear in both Movies and Credits tables.
select m.movie_id, m.title
from movies as m
inner join
credits as c
where m.movie_id=c.movie_id;

-- 7- Display all movies and their ratings (include movies with no ratings).
SELECT
    m.movie_id,
    m.title,
    r.rating
FROM Movies AS m
LEFT JOIN Ratings AS r
    ON m.movie_id = r.movie_id;

-- 8- Display movies that have no ratings.
SELECT
m.title
FROM Movies AS m
left JOIN Ratings AS r
ON m.movie_id = r.movie_id
where r.movie_id is null;


-- 9- Display movie title and average rating (include movies with no ratings).
select m.title, avg(rating)
from movies as m
left join 
ratings as r
on m.movie_id=r.movie_id
group by m.title;

-- 10- Display all movie IDs from Movies and Ratings, matched where possible.
SELECT
    m.movie_id AS movie_id,
    r.movie_id AS rating_movie_id
FROM Movies AS m
LEFT JOIN Ratings AS r
    ON m.movie_id = r.movie_id
UNION
SELECT
    m.movie_id AS movie_id,
    r.movie_id AS rating_movie_id
FROM Movies AS m
RIGHT JOIN Ratings AS r
    ON m.movie_id = r.movie_id;
   
 
-- 11- Identify movies that exist in Movies but not in Ratings, and movies that exist in Ratings but not in Movies.
SELECT
    m.movie_id AS movie_id,
    r.movie_id AS rating_movie_id
FROM Movies AS m
LEFT JOIN Ratings AS r
ON m.movie_id = r.movie_id
where r.movie_id is null

UNION all
SELECT

    m.movie_id AS movie_id,
    r.movie_id AS rating_movie_id
FROM Movies AS m
RIGHT JOIN Ratings AS r
ON m.movie_id = r.movie_id
where m.movie_id is null;

-- 12- Display a list of all movie IDs from Movies and Ratings without duplicates.
SELECT movie_id AS movie_id
FROM Movies

UNION

SELECT movie_id
FROM Ratings;

-- 13- Display a list of all movie IDs from Movies and Ratings including duplicates.
SELECT movie_id AS movie_id
FROM Movies

UNION all

SELECT movie_id
FROM Ratings;

-- 14- Display all movie titles and all user IDs in a single column.
SELECT title AS item
FROM Movies

UNION ALL

SELECT user_id
FROM Ratings;

-- 15- Display movies that have ratings from more than 10 different users.
SELECT
m.movie_id,
m.title,
COUNT(DISTINCT r.user_id) AS total_users
FROM Movies AS m
INNER JOIN Ratings AS r
ON m.movie_id = r.movie_id
GROUP BY m.movie_id, m.title
HAVING COUNT(DISTINCT r.user_id) > 10;


-- 16- Display movies whose average rating is higher than the overall average rating.
select m.movie_id, title, avg(r.rating)
from movies as m
inner join
ratings as r
group by m.movie_id, title
HAVING AVG(r.rating) > (
    SELECT AVG(rating)
    FROM Ratings)
;

-- 17- Display movies that appear in Credits but have no ratings. 
SELECT DISTINCT
    m.movie_id,
    m.title
FROM Movies AS m
INNER JOIN Credits AS c
    ON m.movie_id = c.movie_id
LEFT JOIN Ratings AS r
    ON m.movie_id = r.movie_id
WHERE r.movie_id IS NULL;