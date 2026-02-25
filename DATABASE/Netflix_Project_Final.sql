CREATE DATABASE netflix_project;
USE netflix_project;
CREATE TABLE netflix_originals (
    Title VARCHAR(255),
    GenreID VARCHAR(10),
    Runtime INT,
    IMDBScore DECIMAL(3,1),
    Language VARCHAR(50),
    Premiere_Date VARCHAR(20)
);
CREATE TABLE genre_details (
    GenreID VARCHAR(10),
    Genre VARCHAR(100)
);
SELECT g.Genre, AVG(n.IMDBScore) AS Avg_Score
FROM netflix_originals n
JOIN genre_details g ON n.GenreID = g.GenreID
GROUP BY g.Genre;

SELECT g.Genre, AVG(n.IMDBScore) AS Avg_Score
FROM netflix_originals n
JOIN genre_details g ON n.GenreID = g.GenreID
GROUP BY g.Genre
HAVING AVG(n.IMDBScore) > 7.5;

SELECT Title, IMDBScore
FROM netflix_originals
ORDER BY IMDBScore DESC;

SELECT Title, Runtime
FROM netflix_originals
ORDER BY Runtime DESC
LIMIT 10;

SELECT n.Title, g.Genre
FROM netflix_originals n
JOIN genre_details g
ON n.GenreID = g.GenreID;

SELECT 
    Title,
    GenreID,
    IMDBScore,
    RANK() OVER (PARTITION BY GenreID ORDER BY IMDBScore DESC) AS Rank_in_Genre
FROM netflix_originals;

SELECT Title, IMDBScore
FROM netflix_originals
WHERE IMDBScore > (
    SELECT AVG(IMDBScore) FROM netflix_originals
);

SELECT g.Genre, COUNT(*) AS Total
FROM netflix_originals n
JOIN genre_details g ON n.GenreID = g.GenreID
GROUP BY g.Genre;

SELECT g.Genre, COUNT(*) AS High_Rated_Count
FROM netflix_originals n
JOIN genre_details g ON n.GenreID = g.GenreID
WHERE n.IMDBScore > 8
GROUP BY g.Genre
HAVING COUNT(*) > 5;

SELECT 
    g.Genre,
    AVG(n.IMDBScore) AS Avg_Score,
    COUNT(*) AS Movie_Count
FROM netflix_originals n
JOIN genre_details g ON n.GenreID = g.GenreID
GROUP BY g.Genre
ORDER BY Avg_Score DESC
LIMIT 3;