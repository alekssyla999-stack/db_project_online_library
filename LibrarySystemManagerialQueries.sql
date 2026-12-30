/* 1. Display all records in the User table for users whose FirstName begins with the letter 'A'. */
SELECT *
FROM User
WHERE FirstName LIKE 'A%';


/* 2. Display the book title and language for all books published after the year 2009. */
SELECT Title, Language
FROM Book
WHERE PublicationYear > 2009;

/* 3. Display all book titles written by American authors. */
SELECT b.Title
FROM Book b
JOIN Book_Author ba ON b.BookID = ba.BookID
JOIN Author a ON ba.AuthorID = a.AuthorID
WHERE a.Nationality = 'American';

/* 4. Show the biography and birth year of the oldest author. */
SELECT AuthorBiography, AuthorBirthYear
FROM Author
ORDER BY AuthorBirthYear ASC
LIMIT 1;

/* 5. Show the publisher's name and country for all books that have an average rating over 4. */
SELECT DISTINCT p.PublisherName, p.PublisherCountry
FROM Publisher p
JOIN Book b ON p.PublisherID = b.PublisherID
JOIN Review r ON b.BookID = r.BookID
GROUP BY p.PublisherID, p.PublisherName, p.PublisherCountry, b.BookID
HAVING AVG(r.Rating) > 4;

/* 6. Show the category ID and name for the books that have received the highest rating. */
SELECT DISTINCT c.CategoryID, c.CategoryName
FROM Category c
JOIN Book b ON c.CategoryID = b.CategoryID
JOIN Review r ON b.BookID = r.BookID
WHERE r.Rating = (SELECT MAX(Rating) FROM Review);

/* 7. Show the titles and formats of the books that have received at least one rating before December 1, 2026. */
SELECT DISTINCT b.Title, b.Format
FROM Book b
JOIN Review r ON b.BookID = r.BookID
WHERE r.ReviewDate < '2026-12-01';

/* 8. Show the department ID and name for all users who have written a comment. */
SELECT DISTINCT d.DepartmentID, d.DepartmentName
FROM Department d
JOIN User u ON d.DepartmentID = u.DepartmentID
JOIN Review r ON u.UserID = r.UserID
WHERE r.Comment IS NOT NULL;

/* 9. Show the most frequent book format in the digital library. */
SELECT Format, COUNT(*) AS TotalBooks
FROM Book
GROUP BY Format
ORDER BY TotalBooks DESC
LIMIT 1;

/* 10. Show the most common category name of the publishers based in the USA. */
SELECT c.CategoryName, COUNT(*) AS TotalBooks
FROM Category c
JOIN Book b ON c.CategoryID = b.CategoryID
JOIN Publisher p ON b.PublisherID = p.PublisherID
WHERE p.PublisherCountry = 'USA'
GROUP BY c.CategoryID, c.CategoryName
ORDER BY TotalBooks DESC
LIMIT 1;

/* 11. Show the ID, first name, and last name of the user who has accessed at least one book written by Alan Beaulieu. */
SELECT DISTINCT u.UserID, u.FirstName, u.LastName
FROM User u
JOIN DigitalAccess da ON u.UserID = da.UserID
JOIN Book b ON da.BookID = b.BookID
JOIN Book_Author ba ON b.BookID = ba.BookID
JOIN Author a ON ba.AuthorID = a.AuthorID
WHERE a.AuthorFirstName = 'Alan' AND a.AuthorLastName = 'Beaulieu';

/* 12. Show the first name and last name of the user who has accessed the Databases category the most. */
SELECT u.FirstName, u.LastName, COUNT(*) AS AccessCount
FROM User u
JOIN DigitalAccess da ON u.UserID = da.UserID
JOIN Book b ON da.BookID = b.BookID
JOIN Category c ON b.CategoryID = c.CategoryID
WHERE c.CategoryName = 'Databases'
GROUP BY u.UserID, u.FirstName, u.LastName
ORDER BY AccessCount DESC
LIMIT 1;

/* 13. Show the title and format of the book that has the latest publication year. */
SELECT Title, Format
FROM Book
ORDER BY PublicationYear DESC
LIMIT 1;

/* 14. Show the title and format of the book that has been accessed the most by users whose role is Student. */
SELECT b.Title, b.Format, COUNT(*) AS StudentAccessCount
FROM Book b
JOIN DigitalAccess da ON b.BookID = da.BookID
JOIN User u ON da.UserID = u.UserID
WHERE u.Role = 'Student'
GROUP BY b.BookID, b.Title, b.Format
ORDER BY StudentAccessCount DESC
LIMIT 1;

/* 15. Show the faculty name and the first name of the user who has given the most ratings in 2026. */
SELECT d.FacultyName, u.FirstName, COUNT(r.ReviewID) AS TotalRatings
FROM Review r
JOIN User u ON r.UserID = u.UserID
JOIN Department d ON u.DepartmentID = d.DepartmentID
WHERE YEAR(r.ReviewDate) = 2026
GROUP BY u.UserID, d.FacultyName, u.FirstName
ORDER BY TotalRatings DESC
LIMIT 1;



/* 16. Display the titles of books in English language and format pdf, ordered alphabetically by title. */
SELECT Title
FROM Book
WHERE Language = 'English' AND Format = 'PDF'
ORDER BY Title ASC;

/* 17. Display the first name, last name, and role of all users belonging to a selected role, sorted by last name. */
SELECT FirstName, LastName, Role
FROM User
WHERE Role = 'Student'
ORDER BY LastName ASC;

/* 18. Show the publisher name and country for all publishers based outside the USA, ordered by country and publisher name. */
SELECT PublisherName, PublisherCountry
FROM Publisher
WHERE PublisherCountry <> 'USA'
ORDER BY PublisherCountry ASC, PublisherName ASC;

/* 19. Display the titles of books that have never been accessed by any user. */
SELECT b.Title
FROM Book b
LEFT JOIN DigitalAccess da ON b.BookID = da.BookID
WHERE da.AccessID IS NULL;

/* 20. Show each category name and the total number of distinct authors whose books belong to that category, ordered from highest to lowest. */
SELECT c.CategoryName, COUNT(DISTINCT ba.AuthorID) AS TotalAuthors
FROM Category c
LEFT JOIN Book b ON c.CategoryID = b.CategoryID
LEFT JOIN Book_Author ba ON b.BookID = ba.BookID
GROUP BY c.CategoryID, c.CategoryName
ORDER BY TotalAuthors DESC;

/* 21. Show the average book rating for each format, including only formats with at least three ratings, ordered by average rating. */
SELECT b.Format, ROUND(AVG(r.Rating), 2) AS AvgRating
FROM Book b
JOIN Review r ON b.BookID = r.BookID
GROUP BY b.Format
HAVING COUNT(r.ReviewID) >= 3
ORDER BY AvgRating DESC;

/* 22. For each department, show the total number of users and how many of them have written at least one comment. */
SELECT
d.DepartmentName,
COUNT(DISTINCT u.UserID) AS TotalUsers,
COUNT(DISTINCT r.UserID) AS UsersWithComments
FROM Department d
LEFT JOIN User u ON d.DepartmentID = u.DepartmentID
LEFT JOIN Review r ON u.UserID = r.UserID AND r.Comment IS NOT NULL
GROUP BY d.DepartmentID, d.DepartmentName
ORDER BY d.DepartmentName ASC;

/* 23. Show the total number of accesses for each book, ordered from most accessed to least accessed. */
SELECT
b.Title,
c.CategoryName,
COUNT(da.AccessID) AS TotalAccesses
FROM Book b
JOIN Category c ON b.CategoryID = c.CategoryID
LEFT JOIN DigitalAccess da ON b.BookID = da.BookID
GROUP BY b.BookID, b.Title, c.CategoryName
ORDER BY TotalAccesses DESC, b.Title ASC;

/* 24. Show the total number of distinct users who have accessed each book category. */
SELECT
c.CategoryName,
COUNT(DISTINCT da.UserID) AS TotalUsers
FROM Category c
LEFT JOIN Book b ON c.CategoryID = b.CategoryID
LEFT JOIN DigitalAccess da ON b.BookID = da.BookID
GROUP BY c.CategoryID, c.CategoryName
ORDER BY TotalUsers DESC, c.CategoryName ASC;

/* 25. Display the first name, last name, and ID of users who have accessed at least one book and submitted a rating for every distinct book they accessed. */
SELECT u.UserID, u.FirstName, u.LastName
FROM User u
JOIN DigitalAccess da ON u.UserID = da.UserID
LEFT JOIN Review r ON da.UserID = r.UserID AND da.BookID = r.BookID
GROUP BY u.UserID, u.FirstName, u.LastName
HAVING COUNT(DISTINCT da.BookID) >= 1
AND COUNT(DISTINCT da.BookID) = COUNT(DISTINCT r.BookID);