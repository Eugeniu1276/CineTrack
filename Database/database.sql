-- CineTrackDB database schema

CREATE DATABASE IF NOT EXISTS CineTrackDB;
USE CineTrackDB;

CREATE TABLE IF NOT EXISTS Genres (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS Movies (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(255) NOT NULL,
    GenreId INT NOT NULL,
    ReleaseYear INT NOT NULL,
    FOREIGN KEY (GenreId) REFERENCES Genres(Id)
);

-- Query to display movies with their genre name
SELECT
    m.Id,
    m.Title,
    g.Name AS Genre,
    m.ReleaseYear
FROM Movies m
JOIN Genres g ON m.GenreId = g.Id
ORDER BY m.Title;
