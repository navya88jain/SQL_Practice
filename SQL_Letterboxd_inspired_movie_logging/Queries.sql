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

