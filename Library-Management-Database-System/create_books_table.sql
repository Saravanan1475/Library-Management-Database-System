CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    author_id INT,
    category VARCHAR(50),
    total_copies INT NOT NULL,
    available_copies INT NOT NULL,

    FOREIGN KEY (author_id)
    REFERENCES authors(author_id),

    CHECK (total_copies >= 0),
    CHECK (available_copies >= 0),
    CHECK (available_copies <= total_copies)
);

-- Insert Users

INSERT INTO books
(title, author_id, category, total_copies, available_copies)
VALUES
('Thirukkural', 1, 'Literary Genre', 5, 5),
('Five Point Someone', 2, 'Novel', 4, 4),
('Wings of Fire', 3, 'Biography', 6, 6),
('The Monk Who Sold His Ferrari', 4, 'Self Help', 3, 3),
('The Alchemist', 5, 'Fiction', 5, 5);

UPDATE books
SET title = 'Thirukkural',
    author_id = 1,
    category = 'Literature',
    total_copies = 5,
    available_copies = 5
WHERE book_id = 1;


INSERT INTO books
(title, author_id, category, total_copies, available_copies)
VALUES
('The Hound of the Baskervilles', 2, 'Mystery', 4, 4),
('The Blue Umbrella', 3, 'Story', 5, 5),
('The Girl with the Dragon Tattoo', 4, 'Crime', 4, 4),
('A Brief History of Nearly Everything', 5, 'General Knowledge', 5, 5);

SELECT b.book_id, b.title, a.author_name, b.category, b.total_copies, b.available_copies
FROM books b JOIN authors a ON b.author_id = a.author_id;
DELETE FROM books
WHERE book_id IN (15, 16, 17, 18);

UPDATE books SET book_id = 2 WHERE book_id = 11;
UPDATE books SET book_id = 3 WHERE book_id = 12;
UPDATE books SET book_id = 4 WHERE book_id = 13;
UPDATE books SET book_id = 5 WHERE book_id = 14;

-- Update book category

UPDATE books
SET category = 'Tolkappiyam' WHERE book_id = 4;

-- Update user phone number
UPDATE users
SET phone = '9000000000' WHERE user_id = 1;

-- Delete a user
DELETE FROM users WHERE user_id = 5;

-- Search book by title
SELECT * FROM books WHERE title LIKE '%Fire%';
-- Books with more than 3 available copies
SELECT * FROM books WHERE available_copies > 3;
-- Display books with low availability
SELECT * FROM books WHERE available_copies <= 2;
-- Display books in selected categories
SELECT * FROM books WHERE category IN ('Fiction', 'Novel');

SELECT
    books.book_id,
    books.title,
    authors.author_name
FROM books INNER JOIN authors ON books.author_id = authors.author_id;

-- left joint

SELECT
    authors.author_name,
    books.title
FROM authors
LEFT JOIN books ON authors.author_id = books.author_id;

-- Multiple JOIN

SELECT
    issue_transactions.transaction_id,
    users.name,
    books.title,
    issue_transactions.issue_date,
    issue_transactions.due_date,
    issue_transactions.status
FROM issue_transactions INNER JOIN users ON issue_transactions.user_id = users.user_id

INNER JOIN books ON issue_transactions.book_id = books.book_id;

-- Aggregate Functions

-- Total number of books
SELECT COUNT(*) FROM books;

-- Total number of users
SELECT COUNT(*) FROM users;

-- Total available book copies
SELECT SUM(available_copies) FROM books;

-- Average book copies
SELECT AVG(total_copies) FROM books;

-- Maximum book copies
SELECT MAX(total_copies) FROM books;

-- Minimum book copies
SELECT MIN(total_copies) FROM books;

-- GROUP BY Count books category-wise

SELECT category,COUNT(*) AS total_books FROM books GROUP BY category;

START TRANSACTION;
UPDATE books SET available_copies = available_copies - 1 WHERE book_id = 1 AND available_copies > 0;
-- Check whether one copy was updated.
SELECT ROW_COUNT();

-- If the result is 1,execute:

INSERT INTO issue_transactions (user_id, book_id, issue_date, due_date, status) VALUES
(1, 1, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 14 DAY), 'ISSUED');
COMMIT;
-- If the result is 0, execute:
ROLLBACK;
-- When the user returns the book
START TRANSACTION;
UPDATE issue_transactions SET  return_date = CURDATE(),status = 'RETURNED' WHERE transaction_id = 1 AND status = 'ISSUED';
SELECT ROW_COUNT();

-- If one row was updated, execute

UPDATE books SET available_copies = available_copies + 1 WHERE book_id = 1;
COMMIT;

-- If no row was updated
ROLLBACK;

-- Assume the library charges ₹5 per day for late returns
SELECT
    transaction_id,
    user_id,
    book_id,
    due_date,
    return_date,
    GREATEST( DATEDIFF(return_date, due_date),0  ) * 5 AS fine_amount FROM issue_transactions WHERE status = 'RETURNED';
-- Currently Issued Books
SELECT * FROM issue_transactions WHERE status = 'ISSUED';
-- Overdue Books
SELECT * FROM issue_transactions
WHERE status = 'ISSUED' AND due_date < CURDATE();
-- Most Borrowed Books
SELECT
    books.title,COUNT(issue_transactions.transaction_id) AS borrow_count
FROM books INNER JOIN issue_transactions ON books.book_id = issue_transactions.book_id GROUP BY books.book_id, books.title ORDER BY borrow_count DESC;
-- User Borrowing History
SELECT
    users.name,
    books.title,
    issue_transactions.issue_date,
    issue_transactions.return_date,
    issue_transactions.status
FROM issue_transactions JOIN users ON issue_transactions.user_id = users.user_id
JOIN books ON issue_transactions.book_id = books.book_id ORDER BY issue_transactions.issue_date DESC;
