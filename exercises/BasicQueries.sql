USE movie_database;

/*
1. From the following table, write a SQL query to find the name and year of the movies. Return movie title, movie release year.

Sample table(s): movie
*/
SELECT mov_title, mov_year
FROM movie;

/*
2. From the following table, write a SQL query to find when the movie 'American Beauty' released. Return movie release year. 

Sample table(s): movie
*/
SELECT mov_year
FROM movie
WHERE mov_title = 'American Beauty';

/*
3. From the following table, write a SQL query to find the movie that was released in 1999. Return movie title. 

Sample table(s): movie
*/
SELECT mov_title
FROM movie
WHERE mov_year = 1999;

/*
4. From the following table, write a SQL query to find those movies, which were released before 1998. Return movie title. 

Sample table(s): movie
*/
SELECT mov_title
FROM movie
WHERE mov_year < 1998;

/*
5. From the following tables, write a SQL query to find the name of all reviewers and movies together in a single list. 

Sample table(s): movie, reviewer
*/
SELECT r.rev_name
FROM reviewer r
UNION
SELECT m.mov_title
FROM movie m;

/*
6. From the following table, write a SQL query to find all reviewers who have rated seven or more stars to their rating. Return reviewer name. 

Sample table(s): reviewer, rating
*/
SELECT reviewer.rev_name
FROM reviewer, rating
WHERE rating.rev_id = reviewer.rev_id AND rating.rev_stars >= 7 AND reviewer.rev_name IS NOT NULL;

/*
7. From the following tables, write a SQL query to find the movies without any rating. Return movie title. 

Sample table(s): movie, rating
*/
SELECT mov_title
FROM movie
WHERE mov_id NOT IN (
    SELECT mov_id
    FROM rating
);

/*
8. From the following table, write a SQL query to find the movies with ID 905 or 907 or 917. Return movie title. 

Sample table(s): movie
*/
SELECT mov_title
FROM movie
WHERE mov_id IN (
    905, 907, 917
);

/*
9. From the following table, write a SQL query to find the movie titles that contain the word 'Boogie Nights'. 
Sort the result-set in ascending order by movie year. Return movie ID, movie title and movie release year. 

Sample table(s): movie
*/
SELECT mov_id, mov_title, mov_year
FROM movie
WHERE mov_title LIKE '%Boogie%Nights%'
ORDER BY mov_year;

/*
10. From the following table, write a SQL query to find those actors with the first name 'Woody' and the last name 'Allen'. Return actor ID. 

Sample table(s): actor
*/
SELECT act_id
FROM actor
WHERE act_fname = 'Woody' and act_lname = 'Allen';