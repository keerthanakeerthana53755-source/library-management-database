-- =====================================================
-- Useful Queries for Library Management Database
-- =====================================================
USE library_management;

-- 1. List all books currently issued (not yet returned)
SELECT b.title, m.member_name, bi.issue_date, bi.due_date
FROM book_issues bi
JOIN books b ON bi.book_id = b.book_id
JOIN members m ON bi.member_id = m.member_id
WHERE bi.return_date IS NULL;

-- 2. Find overdue books (due date passed, not returned) as of today
SELECT b.title, m.member_name, bi.due_date,
       DATEDIFF(CURDATE(), bi.due_date) AS days_overdue
FROM book_issues bi
JOIN books b ON bi.book_id = b.book_id
JOIN members m ON bi.member_id = m.member_id
WHERE bi.return_date IS NULL AND bi.due_date < CURDATE();

-- 3. Total fine collected so far
SELECT SUM(fine_amount) AS total_fine_collected
FROM book_issues;

-- 4. Number of books available per category
SELECT c.category_name, SUM(b.available_copies) AS available_books
FROM books b
JOIN categories c ON b.category_id = c.category_id
GROUP BY c.category_name;

-- 5. Most issued (most popular) books
SELECT b.title, COUNT(bi.issue_id) AS times_issued
FROM book_issues bi
JOIN books b ON bi.book_id = b.book_id
GROUP BY b.title
ORDER BY times_issued DESC;

-- 6. Members who currently have overdue fines
SELECT m.member_name, SUM(bi.fine_amount) AS total_fine
FROM book_issues bi
JOIN members m ON bi.member_id = m.member_id
GROUP BY m.member_name
HAVING total_fine > 0;

-- 7. Trigger: automatically decrease available_copies when a book is issued
DELIMITER //
CREATE TRIGGER after_book_issue
AFTER INSERT ON book_issues
FOR EACH ROW
BEGIN
    UPDATE books
    SET available_copies = available_copies - 1
    WHERE book_id = NEW.book_id;
END//
DELIMITER ;

-- 8. Trigger: automatically increase available_copies when a book is returned
DELIMITER //
CREATE TRIGGER after_book_return
AFTER UPDATE ON book_issues
FOR EACH ROW
BEGIN
    IF NEW.return_date IS NOT NULL AND OLD.return_date IS NULL THEN
        UPDATE books
        SET available_copies = available_copies + 1
        WHERE book_id = NEW.book_id;
    END IF;
END//
DELIMITER ;

-- 9. View: quick summary of book availability
CREATE VIEW book_availability_view AS
SELECT b.title, a.author_name, c.category_name, b.available_copies, b.total_copies
FROM books b
JOIN authors a ON b.author_id = a.author_id
JOIN categories c ON b.category_id = c.category_id;

SELECT * FROM book_availability_view;
