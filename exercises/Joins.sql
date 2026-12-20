USE movie_database;

/*
1. From the following tables, write a SQL query to find all reviewers whose ratings contain a NULL value. Return reviewer name.

Sample table(s): reviewer, rating
*/
SELECT reviewer.rev_name
FROM reviewer
JOIN rating
ON reviewer.rev_id = rating.rev_id
WHERE rating.rev_stars IS NULL;

/*
2. From the following tables, write a SQL query to find out who was cast in the movie 'Annie Hall'. Return actor first name, last name and role.

Sample table(s): actor, movie_cast, movie
*/
SELECT actor.act_fname, actor.act_lname, movie_cast.role
FROM actor
JOIN movie_cast
ON actor.act_id = movie_cast.act_id
JOIN movie
ON movie_cast.mov_id = movie.mov_id
WHERE movie.mov_title = 'Annie Hall';

/*
3. From the following tables, write a SQL query to find the director who directed a movie that featured a role in 'Eyes Wide Shut'. Return director first name, last name and movie title.

Sample table(s): director, movie_direction, movie_cast, movie
*/
SELECT director.dir_fname, director.dir_lname, movie.mov_title
FROM director
JOIN movie_direction
ON director.dir_id = movie_direction.dir_id
JOIN movie
ON movie_direction.mov_id = movie.mov_id
JOIN movie_cast
ON movie.mov_id = movie_cast.mov_id
WHERE role IS NOT NULL AND movie.mov_title = 'Eyes Wide Shut' AND movie_cast.mov_id = movie.mov_id;

/*
4. From the following tables, write a SQL query to find the director of a movie that cast a role as Sean Maguire. Return director first name, last name and movie title.

Sample table(s): director, movie_direction, movie_cast, movie
*/
SELECT director.dir_fname, director.dir_lname, movie.mov_title
FROM director
NATURAL JOIN movie_direction
NATURAL JOIN movie_cast
NATURAL JOIN movie
WHERE movie_cast.role = 'Sean Maguire';

/*
5. From the following tables, write a SQL query to find out which actors have not appeared in any movies between 1990 and 2000 (Begin and end values are included.). Return actor first name, last name, movie title and release year.

Sample table(s): actor, movie_cast, movie
*/
SELECT actor.act_fname, actor.act_lname, movie.mov_title, movie.mov_year
FROM actor
JOIN movie_cast
ON actor.act_id = movie_cast.act_id
JOIN movie
ON movie_cast.mov_id = movie.mov_id
WHERE mov_year NOT BETWEEN 1990 AND 2000;

/*
6. From the following tables, write a SQL query to find the directors who have directed films in a variety of genres. Group the result set on director first name, last name and generic title. Sort the result-set in ascending order by director first name and last name. Return director first name, last name and number of genres movies.

Sample table(s): director, movie_direction, genres, movie_genres
*/
SELECT dir_fname, dir_lname, gen_title, COUNT(gen_title)
FROM director
NATURAL JOIN movie_direction
NATURAL JOIN movie_genres
NATURAL JOIN genres
GROUP BY dir_fname, dir_lname, gen_title
ORDER BY dir_fname, dir_lname;

/*
7. From the following tables, write a SQL query to find the movies with year and genres. Return movie title, movie year and generic title.

Sample table(s): movie, genres, movie_genres
*/
SELECT movie.mov_title, movie.mov_year, genres.gen_title
FROM movie
NATURAL JOIN movie_genres
NATURAL JOIN genres;

/*
8. From the following tables, write a SQL query to find all the movies with year, genres, and name of the director.

Sample table(s): movie, genres, movie_genres, director, movie_direction
*/
SELECT mov_title, mov_year, gen_title, dir_fname, dir_lname
FROM movie
NATURAL JOIN movie_genres
NATURAL JOIN genres
NATURAL JOIN movie_direction
NATURAL JOIN director;

/*
9. From the following tables, write a SQL query to find the movies released before 1st January 1989. Sort the result-set in descending order by date of release. Return movie title, release year, date of release, duration, and first and last name of the director.

Sample table(s): movie, director, movie_direction
*/
SELECT movie.mov_title, movie.mov_year, movie.mov_dt_rel, movie.mov_time, director.dir_fname, director.dir_lname
FROM movie
JOIN movie_direction
ON movie.mov_id = movie_direction.mov_id
JOIN director
ON movie_direction.dir_id = director.dir_id
WHERE movie.mov_dt_rel < '1989/01/01'
ORDER BY movie.mov_dt_rel DESC;

/*
10. From the following table, write a SQL query to calculate the average movie length and count the number of movies in each genre. Return genre title, average time and number of movies for each genre.

Sample table(s): movie, genres, movie_genres
*/
SELECT genres.gen_title, AVG(movie.mov_time) AS average_time, COUNT(gen_title) AS number_of_movies_in_genre
FROM movie
NATURAL JOIN movie_genres
NATURAL JOIN genres
GROUP BY gen_title;

/*
11. From the following table, write a SQL query to find movies with the shortest duration. Return movie title, movie year, director first name, last name, actor first name, last name and role.

Sample table(s): movie, actor, director, movie_direction, movie_cast
*/
SELECT movie.mov_title, movie.mov_year, director.dir_fname, director.dir_lname, actor.act_fname, actor.act_lname, movie_cast.role
FROM movie
NATURAL JOIN movie_direction
NATURAL JOIN director
NATURAL JOIN movie_cast
NATURAL JOIN actor
WHERE mov_time = (
    SELECT MIN(mov_time)
    FROM movie
);

/*
12. From the following table, write a SQL query to find the years in which a movie received a rating of 3 or 4. Sort the result in increasing order on movie year.

Sample table(s): movie, rating
*/


/*
13. From the following tables, write a SQL query to get the reviewer name, movie title, and stars in an order that reviewer name will come first, then by movie title, and lastly by number of stars.

Sample table(s): movie, rating, reviewer
*/


/*
14. From the following table, write a SQL query to find those movies that have at least one rating and received the most stars. Sort the result-set on movie title. Return movie title and maximum review stars.

Sample table(s): movie, rating
*/


/*
15. From the following table, write a SQL query to find out which movies have received ratings. Return movie title, director first name, director last name and review stars.

Sample table(s): movie, rating, movie_direction, director
*/


/*
16. From the following table, write a SQL query to find movies in which one or more actors have acted in more than one film. Return movie title, actor first and last name, and the role.

Sample table(s): movie, movie_cast, actor
*/


/*
17. From the following tables, write a SQL query to find the actor whose first name is 'Claire' and last name is 'Danes'. Return director first name, last name, movie title, actor first name and last name, role.

Sample table(s): movie, movie_cast, actor, director, movie_direction
*/


/*
18. From the following table, write a SQL query to find for actors whose films have been directed by them. Return actor first name, last name, movie title and role.

Sample table(s): movie, movie_cast, actor, director, movie_direction
*/


/*
19. From the following tables, write a SQL query to find the cast list of the movie 'Chinatown'. Return first name, last name.

Sample table(s): movie, movie_cast, actor
*/


/*
20. From the following tables, write a SQL query to find those movies where actor's first name is 'Harrison' and last name is 'Ford'. Return movie title.

Sample table(s): movie, movie_cast, actor
*/


/*
21. From the following tables, write a SQL query to find the highest-rated movies. Return movie title, movie year, review stars and releasing country.

Sample table(s): movie, rating
*/


/*
22. From the following tables, write a SQL query to find the highest-rated 'Mystery Movies'. Return the title, year, and rating.

Sample table(s): movie, genres, movie_genres, rating
*/


/*
23. From the following tables, write a SQL query to find the years when most of the 'Mystery Movies' produced. Count the number of generic title and compute their average rating. Group the result set on movie release year, generic title. Return movie year, generic title, number of generic title and average rating.

Sample table(s): movie, genres, movie_genres, rating
*/


/*
24. From the following tables, write a query in SQL to generate a report, which contain the fields movie title, name of the female actor, year of the movie, role, movie genres, the director, date of release, and rating of that movie.

Sample table(s): movie, genres, movie_genres, rating, actor, director, movie_direction, movie_cast
*/
