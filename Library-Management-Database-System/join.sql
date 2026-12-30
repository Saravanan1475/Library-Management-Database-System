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