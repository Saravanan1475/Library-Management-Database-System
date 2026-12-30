
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    registration_date DATE
);

-- Insert Users

INSERT INTO users
(name, email, phone, registration_date)
VALUES
('Saravanan', 'saravanan@gmail.com', '9876543210', '2026-12-01'),
('Suriya', 'suriya@gmail.com', '9876543211', '2026-12-02'),
('Karthik', 'karthik@gmail.com', '9876543212', '2026-12-03'),
('Arun', 'arun@gmail.com', '9876543213', '2026-12-04'),
('Vijay', 'vijay@gmail.com', '9876543214', '2026-12-05');