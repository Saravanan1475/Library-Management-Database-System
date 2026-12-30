CREATE TABLE authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    author_name VARCHAR(100) NOT NULL
);

-- Insert Authors

INSERT INTO authors (author_name)
VALUES
('Thiruvalluvar'),
('Chetan Bhagat'),
('A.P.J. Abdul Kalam'),
('Robin Sharma'),
('Paulo Coelho');

UPDATE authors SET author_name = 'Thiruvalluvar' WHERE author_id = 1;
UPDATE authors SET author_name = 'Arthur Conan Doyle' WHERE author_id = 2;
UPDATE authors SET author_name = 'Ruskin Bond' WHERE author_id = 3;
UPDATE authors SET author_name = 'Stieg Larsson' WHERE author_id = 4;
UPDATE authors SET author_name = 'Bill Bryson' WHERE author_id = 5;

SELECT * FROM authors;
SELECT * FROM books;
DELETE FROM books
WHERE book_id <> 1;