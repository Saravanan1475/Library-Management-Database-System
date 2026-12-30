CREATE TABLE issue_transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    book_id INT NOT NULL,
    issue_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE,
    status ENUM('ISSUED', 'RETURNED')
    DEFAULT 'ISSUED',

    FOREIGN KEY (user_id)
    REFERENCES users(user_id),

    FOREIGN KEY (book_id)
    REFERENCES books(book_id)
);