-- Insertion of Sample Data
-- USERS
INSERT INTO Users (username, email) VALUES
('navya', 'navya@cinema.com'),
('raj', 'raj@fil.com'),
('ananya', 'ananya@movie.com'),
('arjun', 'arjun@cineverse.com'),
('meera', 'meera@film.com'),
('vivek', 'vivek@screen.com'),
('isha', 'isha@reelm.com'),
('karan', 'karan@cinema.com');

-- MOVIES
INSERT INTO Movies (title, release_year, director, genre) VALUES
('Inception', 2010, 'Christopher Nolan', 'Sci-Fi'),
('La La Land', 2016, 'Damien Chazelle', 'Romance'),
('The Dark Knight', 2008, 'Christopher Nolan', 'Action'),
('Parasite', 2019, 'Bong Joon-ho', 'Thriller'),
('Interstellar', 2014, 'Christopher Nolan', 'Sci-Fi'),
('Whiplash', 2014, 'Damien Chazelle', 'Drama'),
('Fight Club', 1999, 'David Fincher', 'Drama'),
('The Godfather', 1972, 'Francis Ford Coppola', 'Crime'),
('The Matrix', 1999, 'Wachowski Sisters', 'Sci-Fi'),
('Spirited Away', 2001, 'Hayao Miyazaki', 'Animation');

-- REVIEWS
INSERT INTO Reviews (user_id, movie_id, rating, review_text) VALUES
(1, 1, 5, 'Mind-bending and brilliant!'),
(2, 1, 4, 'Shouldnt be so confusing and difficult to get'),
(3, 2, 5, 'Beautiful and emotional.'),
(1, 3, 5, 'Masterpiece wow'),
(4, 4, 5, 'Incredible social commentary.'),
(5, 5, 4, 'Visually stunning but a bit long and stretched.'),
(6, 6, 5, 'So intense, amazing performances.'),
(7, 7, 5, 'Blew my mind.'),
(8, 8, 5, 'A timeless classic.'),
(2, 9, 4, 'Revolutionary sci-fi action. Must Watch '),
(3, 10, 5, 'Magical and heartwarming. Love it'),
(5, 2, 3, 'Nice but kind of overrated in my opinion.'),
(6, 3, 4, 'Loved the Joker performance.'),
(7, 5, 5, 'Nolan at his best!'),
(8, 6, 5, 'Whiplash was electrifying.');

-- DIARY
INSERT INTO Diary (user_id, movie_id, rewatch, watched_date) VALUES
(1, 1, FALSE, '2023-01-10'),
(1, 3, TRUE, '2023-03-12'),
(2, 2, FALSE, '2023-02-05'),
(3, 4, FALSE, '2023-04-01'),
(4, 5, FALSE, '2023-05-15'),
(5, 6, TRUE, '2023-06-20'),
(6, 7, FALSE, '2023-07-11'),
(7, 8, TRUE, '2023-08-18'),
(8, 9, FALSE, '2023-09-22'),
(1, 10, FALSE, '2023-10-05'),
(2, 5, TRUE, '2023-10-12'),
(3, 6, FALSE, '2023-11-01'),
(4, 7, FALSE, '2023-11-11'),
(5, 8, TRUE, '2023-12-03'),
(6, 9, FALSE, '2023-12-18');

-- LIKES
INSERT INTO Likes (user_id, review_id) VALUES
(2, 1),
(3, 1),
(1, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(1, 9),
(2, 10),
(3, 11),
(4, 12),
(5, 13),
(6, 14),
(7, 15);

-- FOLLOWERS
INSERT INTO Followers (follower_id, followed_id) VALUES
(1, 2),
(1, 3),
(1, 4),
(2, 1),
(2, 5),
(3, 1),
(3, 6),
(4, 7),
(5, 1),
(6, 8),
(7, 2),
(8, 3);