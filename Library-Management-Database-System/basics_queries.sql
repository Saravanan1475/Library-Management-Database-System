-- Display all books
SELECT * FROM books;

-- Display all users
SELECT * FROM users;

-- Display all authors
SELECT * FROM authors;

-- Find a particular book
SELECT * FROM books
WHERE title = 'The Alchemist';

-- Find books by category
SELECT * FROM books
WHERE category = 'Fiction';

-- Display books with available copies
SELECT * FROM books
WHERE available_copies > 0;

-- Sort books by title
SELECT * FROM books
ORDER BY title ASC;