CREATE TABLE IF NOT EXISTS nomnom (
NAME TEXT,
NEIGHBOURHOOD TEXT,
CUISINE TEXT,
REVIEW REAL,
PRICE TEXT,
HEALTH TEXT
);

-- Insert sample data into the nomnom table
INSERT INTO nomnom (NAME, NEIGHBOURHOOD, CUISINE, REVIEW, PRICE, HEALTH) VALUES
('Peter', 'Brooklyn', 'Steak', 4.4, '$$$$', 'A'),
('Jongro', 'Midtown', 'Korean', 3.5, '$$', 'A'),
('Pocha', 'Midtown', 'Pizza', 4, '$$$', 'B'),
('Lighthouse', 'Queens', 'Chinese', 3.9, '$', 'A'),
('Minca', 'Downtown', 'American', 4.6, '$$$', 'C'),
('Marea', 'Chinatown', 'Chinese', 3.0, '$$', 'A'),
('Dirty Candy', 'Uptown', 'Italian', 4.9, '$$$$', 'B'),
('Di Fara Pizza', 'Brooklyn', 'Pizza', 3.8, '$$$', 'A'),
('Golden Unicorn', 'Uptown', 'Italian', 3.8, '$$', 'A');
SELECT DISTINCT NEIGHBOURHOOD FROM nomnom;

-- Select distinct neighorhoods from nomnom table
SELECT * from nomnom WHERE Cuisine = 'Chinese';

-- Select all records with a review rating of 4 or higher
SELECT * FROM nomnom WHERE REVIEW >= 4;

-- Select all records with italian cusine ans $$ price
Select * FROM nomnom WHERE CUISINE = 'Italian' AND PRICE = '$$$';

-- Select all records where the name contains 'Candy'
SELECT * FROM nomnom WHERE NAME LIKE '%Candy%';

-- Select all recorxds where the neighborhood is Midtown, Downtown, or Chinatown
SELECT * FROM nomnom
WHERE NEIGHBOURHOOD IN ('Midtown', 'Downtown', 'Chinatown');

-- Slect the top 4 records oprdered by review rating to descending orer
SELECT * FROM nomom ORDER BY REVIEW DESC LIMIT 4;