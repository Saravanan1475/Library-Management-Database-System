USE library_management;
SHOW TABLES;

-- Verify Sample Data

SELECT * FROM authors;
SELECT * FROM users;
SELECT * FROM books;
-- testing 
SELECT
    CONSTRAINT_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'library_management'
AND TABLE_NAME = 'issue_transactions'
AND REFERENCED_TABLE_NAME IS NOT NULL;

-- Books Authors check
SELECT
    CONSTRAINT_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'library_management'
AND TABLE_NAME = 'books'
AND REFERENCED_TABLE_NAME IS NOT NULL;

-- book Issue Testing
SELECT book_id, title, total_copies, available_copies
FROM books
WHERE book_id = 1;

START TRANSACTION;
UPDATE books SET available_copies = available_copies - 1 WHERE book_id = 1 AND available_copies > 0;
SELECT ROW_COUNT();
INSERT INTO issue_transactions
(user_id, book_id, issue_date, due_date, status) 
VALUES
(1, 1, CURDATE(),DATE_ADD(CURDATE(), INTERVAL 14 DAY),'ISSUED');
 COMMIT;
SELECT book_id, title, available_copies FROM books WHERE book_id = 1;

-- Transaction ID check

SELECT * FROM issue_transactions WHERE book_id = 1 ORDER BY transaction_id DESC;

START TRANSACTION;

UPDATE issue_transactions
SET return_date = CURDATE(), status = 'RETURNED' WHERE transaction_id = 5 AND status = 'ISSUED';
SELECT ROW_COUNT();

UPDATE books SET available_copies = available_copies + 1 WHERE book_id = 1;
COMMIT;
SELECT * FROM issue_transactions WHERE transaction_id = 5;
SELECT title, available_copies FROM books WHERE book_id = 1;
-- late fine verification
SELECT
    transaction_id,
    due_date,
    return_date,
    GREATEST(DATEDIFF(COALESCE(return_date, CURDATE()),due_date), 0) AS late_days,
    GREATEST(DATEDIFF(COALESCE(return_date, CURDATE()), due_date), 0 ) * 10 AS fine_amount
	FROM issue_transactions;
    -- Late fine verification
    SELECT
    transaction_id,due_date,DATE_ADD(due_date, INTERVAL 5 DAY) AS test_return_date, DATEDIFF( DATE_ADD(due_date, INTERVAL 5 DAY),
	due_date ) AS late_days,DATEDIFF( DATE_ADD(due_date, INTERVAL 5 DAY), due_date) * 10 AS fine_amount FROM issue_transactions
    WHERE transaction_id = 1;
