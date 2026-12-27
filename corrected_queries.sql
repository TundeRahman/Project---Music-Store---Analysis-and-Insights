-- Corrected queries for the Chinook sample database (SQLite syntax).

-- 1. Which album earned the most in the USA?
--    Fix: invoice lines join to tracks on TrackId, not InvoiceLineId.
SELECT a.Title AS album,
       ar.Name AS artist,
       ROUND(SUM(il.UnitPrice * il.Quantity), 2) AS sales_usd
FROM Album a
JOIN Artist ar      ON ar.ArtistId = a.ArtistId
JOIN Track t        ON t.AlbumId = a.AlbumId
JOIN InvoiceLine il ON il.TrackId = t.TrackId
JOIN Invoice i      ON i.InvoiceId = il.InvoiceId
JOIN Customer c     ON c.CustomerId = i.CustomerId
WHERE c.Country = 'USA'
GROUP BY a.AlbumId, a.Title, ar.Name
ORDER BY sales_usd DESC
LIMIT 10;

-- 2. Which states or provinces buy the most rock?
SELECT c.State, c.Country, COUNT(*) AS tracks_bought
FROM Customer c
JOIN Invoice i      ON i.CustomerId = c.CustomerId
JOIN InvoiceLine il ON il.InvoiceId = i.InvoiceId
JOIN Track t        ON t.TrackId = il.TrackId
JOIN Genre g        ON g.GenreId = t.GenreId
WHERE c.State IS NOT NULL AND g.Name = 'Rock'
GROUP BY c.State, c.Country
ORDER BY tracks_bought DESC
LIMIT 10;

-- 3. Which file format do customers buy most?
--    Fix: counts tracks sold, not tracks listed in the catalogue.
SELECT m.Name AS media_type, SUM(il.Quantity) AS tracks_sold
FROM MediaType m
JOIN Track t        ON t.MediaTypeId = m.MediaTypeId
JOIN InvoiceLine il ON il.TrackId = t.TrackId
GROUP BY m.Name
ORDER BY tracks_sold DESC;

-- 4. Which track title earned the most in the USA?
SELECT t.Name AS track, ROUND(SUM(il.UnitPrice * il.Quantity), 2) AS sales_usd
FROM Track t
JOIN InvoiceLine il ON il.TrackId = t.TrackId
JOIN Invoice i      ON i.InvoiceId = il.InvoiceId
JOIN Customer c     ON c.CustomerId = i.CustomerId
WHERE c.Country = 'USA'
GROUP BY t.Name
ORDER BY sales_usd DESC
LIMIT 10;
