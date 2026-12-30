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
