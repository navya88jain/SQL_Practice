# SQL_Practice_Letterboxd_Inspired_Logging
Letterboxd-Inspired SQL Project

This project is a SQL database design + practice set inspired by Letterboxd
 — a platform where users log, review, and rate movies. The project demonstrates database schema creation, data insertion, and analytical queries.

📂 Project Structure

Schema: Tables for Users, Movies, Diary (logs), Reviews, and Likes.

Data: Sample records for movies, users, diary entries, and reviews.

Queries: 10 SQL queries covering SELECT, JOIN, AGGREGATE, RANK, and ROW_NUMBER.

🗄️ Database Schema
Users(user_id, username, email)
Movies(movie_id, title, release_year, genre)
Diary(diary_id, user_id, movie_id, watched_date, rewatch)
Reviews(review_id, user_id, movie_id, rating, review_text)
Likes(like_id, user_id, review_id)

📊 Sample Data

Various Users and Movies.

Diary entries: logs of when users watched movies

Reviews: ratings + review_text from users

Likes: users liking reviews

📝 Queries

Here are the 8 practice SQL queries included in this project:
-- Sample queries to draw valuable conclusions from the data

-- Q1. Top 5 highest-rated movies

SELECT ROW_NUMBER() OVER (ORDER BY AVG(r.rating) DESC) AS 'Rank',
m.title AS Title , ROUND(AVG(r.rating),2) AS Average_Rating
FROM Movies m
JOIN Reviews r ON m.movie_id = r.movie_id
GROUP BY m.title
ORDER BY Average_Rating DESC
LIMIT 5;

-- Q2. Most active users having both (reviews + diary entries)

SELECT u.username AS 'User',
       COUNT(DISTINCT r.review_id) + COUNT(DISTINCT d.diary_id) AS Activity_score
FROM Users u
LEFT JOIN Reviews r ON u.user_id = r.user_id
LEFT JOIN Diary d ON u.user_id = d.user_id
GROUP BY u.username
ORDER BY activity_score DESC;

-- Q3. Movies with the most reviews

SELECT m.title, COUNT(r.review_id) AS review_count
FROM Movies m
JOIN Reviews r ON m.movie_id = r.movie_id
GROUP BY m.title
ORDER BY review_count DESC;

-- Q4. Reviews with most likes

SELECT r.review_id, u.username AS 'User', m.title, COUNT(l.like_id) AS likes
FROM Reviews r
JOIN Users u ON r.user_id = u.user_id
JOIN Movies m ON r.movie_id = m.movie_id
LEFT JOIN Likes l ON r.review_id = l.review_id
GROUP BY r.review_id, u.username, m.title
ORDER BY likes DESC
LIMIT 5;

-- Q5. User's watch history (example: navya)

SELECT u.username AS 'User', m.title, d.watched_date, d.rewatch
FROM Diary d
JOIN Users u ON d.user_id = u.user_id
JOIN Movies m ON d.movie_id = m.movie_id
WHERE u.username = 'navya'
ORDER BY d.watched_date DESC;

-- Q6. Followers feed (recent watches of followed users)

SELECT f.follower_id, u.username AS followed_user, m.title, d.watched_date
FROM Followers f
JOIN Diary d ON f.followed_id = d.user_id
JOIN Movies m ON d.movie_id = m.movie_id
JOIN Users u ON d.user_id = u.user_id
WHERE f.follower_id = 1
ORDER BY d.watched_date DESC;

-- Q7. Directors with highest average ratings

SELECT m.director AS Director, ROUND(AVG(r.rating),2) AS Avg_Director_Rating
FROM Movies m
JOIN Reviews r ON m.movie_id = r.movie_id
GROUP BY m.director
ORDER BY avg_director_rating DESC;

-- Q8. Users who rewatched the most movies

SELECT u.username AS 'User', COUNT(d.diary_id) AS Rewatches
FROM Users u
JOIN Diary d ON u.user_id = d.user_id
WHERE d.rewatch = TRUE
GROUP BY u.username
ORDER BY rewatches DESC;


🚀 How to Run

Install MySQL Workbench or any SQL client.

Create a new schema (e.g., letterboxd_clone).

Run the schema creation queries.

Insert the sample data.

Run the queries above.

🌟 Learnings

Table relationships (1:M, M:M)

INNER JOIN, LEFT JOIN

Aggregations (COUNT, AVG)

Ranking functions (ROW_NUMBER)

Practical design inspired by a real-world platform
