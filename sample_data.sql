-- =====================================================
-- Sample Data for Library Management Database
-- =====================================================
USE library_management;

INSERT INTO authors (author_name, nationality) VALUES
('R.K. Narayan', 'Indian'),
('J.K. Rowling', 'British'),
('Chetan Bhagat', 'Indian'),
('George Orwell', 'British'),
('Agatha Christie', 'British');

INSERT INTO categories (category_name) VALUES
('Fiction'),
('Fantasy'),
('Self-Help'),
('Mystery'),
('Classic');

INSERT INTO books (title, author_id, category_id, isbn, total_copies, available_copies, price) VALUES
('Malgudi Days', 1, 1, '9780143039655', 5, 5, 250.00),
('Harry Potter and the Sorcerer''s Stone', 2, 2, '9780747532699', 8, 6, 450.00),
('Five Point Someone', 3, 1, '9788129104595', 6, 6, 200.00),
('1984', 4, 5, '9780451524935', 4, 3, 300.00),
('Murder on the Orient Express', 5, 4, '9780062693662', 3, 2, 350.00);

INSERT INTO members (member_name, email, phone, join_date) VALUES
('Arun Kumar', 'arun.kumar@example.com', '9876543210', '2025-01-10'),
('Priya Sharma', 'priya.sharma@example.com', '9876543211', '2025-02-15'),
('Vignesh Raj', 'vignesh.raj@example.com', '9876543212', '2025-03-05'),
('Divya Menon', 'divya.menon@example.com', '9876543213', '2025-04-20');

INSERT INTO book_issues (book_id, member_id, issue_date, due_date, return_date, fine_amount) VALUES
(2, 1, '2025-06-01', '2025-06-15', '2025-06-14', 0),
(4, 2, '2025-06-05', '2025-06-19', '2025-06-25', 30),
(5, 3, '2025-06-10', '2025-06-24', NULL, 0),
(2, 4, '2025-06-12', '2025-06-26', NULL, 0);
