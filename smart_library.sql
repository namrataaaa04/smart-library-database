-- Smart Library Recommendation Database
-- MySQL 8 compatible script

DROP DATABASE IF EXISTS smart_library;
CREATE DATABASE smart_library;
USE smart_library;

-- ==========================================
-- 1. TABLE DEFINITIONS (3NF)
-- ==========================================

CREATE TABLE Members (
    member_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL,
    join_date DATE NOT NULL
);

CREATE TABLE Categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE Authors (
    author_id INT PRIMARY KEY,
    author_name VARCHAR(100) NOT NULL
);

CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    author_id INT NOT NULL,
    category_id INT NOT NULL,
    total_copies INT NOT NULL,
    available_copies INT NOT NULL,
    CHECK (total_copies > 0),
    CHECK (available_copies >= 0),
    FOREIGN KEY (author_id) REFERENCES Authors(author_id),
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

-- Junction table for many-to-many between Members and Books
CREATE TABLE Issues (
    issue_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    issue_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE NULL,
    FOREIGN KEY (member_id) REFERENCES Members(member_id) ON DELETE CASCADE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id) ON DELETE CASCADE
);

-- ==========================================
-- 2. SAMPLE DATA
-- ==========================================

-- 5 Categories
INSERT INTO Categories (category_id, category_name) VALUES
(1, 'Programming'),
(2, 'Database Systems'),
(3, 'Fiction'),
(4, 'Data Science'),
(5, 'History');

-- 7 Authors
INSERT INTO Authors (author_id, author_name) VALUES
(1, 'Robert C. Martin'),
(2, 'Abraham Silberschatz'),
(3, 'Chetan Bhagat'),
(4, 'Sudha Murty'),
(5, 'Wes McKinney'),
(6, 'Yuval Noah Harari'),
(7, 'Thomas H. Cormen');

-- 11 Books (Books 10 and 11 are never borrowed)
INSERT INTO Books (book_id, title, author_id, category_id, total_copies, available_copies) VALUES
(1, 'Clean Code', 1, 1, 5, 5),
(2, 'Database System Concepts', 2, 2, 4, 4),
(3, 'Introduction to Algorithms', 7, 1, 4, 4),
(4, 'Python for Data Analysis', 5, 4, 3, 3),
(5, 'Sapiens', 6, 5, 4, 4),
(6, 'Five Point Someone', 3, 3, 3, 3),
(7, 'Wise and Otherwise', 4, 3, 3, 3),
(8, 'The Clean Coder', 1, 1, 3, 3),
(9, 'SQL Quick Guide', 2, 2, 1, 1),
(10, 'Homo Deus', 6, 5, 2, 2),
(11, 'Three Thousand Stitches', 4, 3, 2, 2);

-- 6 Members with Indian names
INSERT INTO Members (member_id, name, email, phone, join_date) VALUES
(1, 'Aarav Sharma', 'aarav.sharma@college.edu', '9876543201', DATE_SUB(CURDATE(), INTERVAL 120 DAY)),
(2, 'Priya Verma', 'priya.verma@college.edu', '9876543202', DATE_SUB(CURDATE(), INTERVAL 110 DAY)),
(3, 'Rohan Kulkarni', 'rohan.kulkarni@college.edu', '9876543203', DATE_SUB(CURDATE(), INTERVAL 95 DAY)),
(4, 'Ananya Iyer', 'ananya.iyer@college.edu', '9876543204', DATE_SUB(CURDATE(), INTERVAL 80 DAY)),
(5, 'Kabir Patel', 'kabir.patel@college.edu', '9876543205', DATE_SUB(CURDATE(), INTERVAL 60 DAY)),
(6, 'Sneha Nair', 'sneha.nair@college.edu', '9876543206', DATE_SUB(CURDATE(), INTERVAL 45 DAY));

-- 25 Issue records (returned, active, and overdue using CURDATE())
INSERT INTO Issues (member_id, book_id, issue_date, due_date, return_date) VALUES
-- Returned books
(1, 1, DATE_SUB(CURDATE(), INTERVAL 60 DAY), DATE_SUB(CURDATE(), INTERVAL 46 DAY), DATE_SUB(CURDATE(), INTERVAL 48 DAY)),
(1, 2, DATE_SUB(CURDATE(), INTERVAL 55 DAY), DATE_SUB(CURDATE(), INTERVAL 41 DAY), DATE_SUB(CURDATE(), INTERVAL 42 DAY)),
(1, 3, DATE_SUB(CURDATE(), INTERVAL 40 DAY), DATE_SUB(CURDATE(), INTERVAL 26 DAY), DATE_SUB(CURDATE(), INTERVAL 28 DAY)),
(2, 1, DATE_SUB(CURDATE(), INTERVAL 58 DAY), DATE_SUB(CURDATE(), INTERVAL 44 DAY), DATE_SUB(CURDATE(), INTERVAL 45 DAY)),
(2, 2, DATE_SUB(CURDATE(), INTERVAL 50 DAY), DATE_SUB(CURDATE(), INTERVAL 36 DAY), DATE_SUB(CURDATE(), INTERVAL 37 DAY)),
(2, 4, DATE_SUB(CURDATE(), INTERVAL 42 DAY), DATE_SUB(CURDATE(), INTERVAL 28 DAY), DATE_SUB(CURDATE(), INTERVAL 29 DAY)),
(2, 8, DATE_SUB(CURDATE(), INTERVAL 35 DAY), DATE_SUB(CURDATE(), INTERVAL 21 DAY), DATE_SUB(CURDATE(), INTERVAL 22 DAY)),
(3, 1, DATE_SUB(CURDATE(), INTERVAL 52 DAY), DATE_SUB(CURDATE(), INTERVAL 38 DAY), DATE_SUB(CURDATE(), INTERVAL 39 DAY)),
(3, 3, DATE_SUB(CURDATE(), INTERVAL 45 DAY), DATE_SUB(CURDATE(), INTERVAL 31 DAY), DATE_SUB(CURDATE(), INTERVAL 30 DAY)),
(3, 8, DATE_SUB(CURDATE(), INTERVAL 30 DAY), DATE_SUB(CURDATE(), INTERVAL 16 DAY), DATE_SUB(CURDATE(), INTERVAL 17 DAY)),
(4, 5, DATE_SUB(CURDATE(), INTERVAL 48 DAY), DATE_SUB(CURDATE(), INTERVAL 34 DAY), DATE_SUB(CURDATE(), INTERVAL 35 DAY)),
(4, 6, DATE_SUB(CURDATE(), INTERVAL 40 DAY), DATE_SUB(CURDATE(), INTERVAL 26 DAY), DATE_SUB(CURDATE(), INTERVAL 27 DAY)),
(4, 7, DATE_SUB(CURDATE(), INTERVAL 32 DAY), DATE_SUB(CURDATE(), INTERVAL 18 DAY), DATE_SUB(CURDATE(), INTERVAL 19 DAY)),
(5, 1, DATE_SUB(CURDATE(), INTERVAL 38 DAY), DATE_SUB(CURDATE(), INTERVAL 24 DAY), DATE_SUB(CURDATE(), INTERVAL 25 DAY)),
(5, 4, DATE_SUB(CURDATE(), INTERVAL 28 DAY), DATE_SUB(CURDATE(), INTERVAL 14 DAY), DATE_SUB(CURDATE(), INTERVAL 15 DAY)),
(6, 6, DATE_SUB(CURDATE(), INTERVAL 35 DAY), DATE_SUB(CURDATE(), INTERVAL 21 DAY), DATE_SUB(CURDATE(), INTERVAL 22 DAY)),

-- Currently issued & OVERDUE (return_date IS NULL and due_date < CURDATE())
(1, 4, DATE_SUB(CURDATE(), INTERVAL 25 DAY), DATE_SUB(CURDATE(), INTERVAL 11 DAY), NULL),
(2, 3, DATE_SUB(CURDATE(), INTERVAL 22 DAY), DATE_SUB(CURDATE(), INTERVAL 8 DAY), NULL),
(3, 2, DATE_SUB(CURDATE(), INTERVAL 20 DAY), DATE_SUB(CURDATE(), INTERVAL 6 DAY), NULL),
(4, 9, DATE_SUB(CURDATE(), INTERVAL 18 DAY), DATE_SUB(CURDATE(), INTERVAL 4 DAY), NULL),

-- Currently issued & NOT yet due (return_date IS NULL and due_date >= CURDATE())
(1, 5, DATE_SUB(CURDATE(), INTERVAL 5 DAY), DATE_ADD(CURDATE(), INTERVAL 9 DAY), NULL),
(2, 5, DATE_SUB(CURDATE(), INTERVAL 4 DAY), DATE_ADD(CURDATE(), INTERVAL 10 DAY), NULL),
(3, 1, DATE_SUB(CURDATE(), INTERVAL 3 DAY), DATE_ADD(CURDATE(), INTERVAL 11 DAY), NULL),
(5, 2, DATE_SUB(CURDATE(), INTERVAL 2 DAY), DATE_ADD(CURDATE(), INTERVAL 12 DAY), NULL),
(6, 7, DATE_SUB(CURDATE(), INTERVAL 1 DAY), DATE_ADD(CURDATE(), INTERVAL 13 DAY), NULL);

-- Sync available_copies = total_copies minus currently issued copies
UPDATE Books b
SET b.available_copies = b.total_copies - (
    SELECT COUNT(*)
    FROM Issues i
    WHERE i.book_id = b.book_id AND i.return_date IS NULL
)
WHERE b.book_id > 0;


-- ==========================================
-- 3. QUERIES (Q1 to Q21)
-- ==========================================

-- Q1: View all books with author and category
SELECT b.book_id, b.title, a.author_name, c.category_name, b.total_copies, b.available_copies
FROM Books b
JOIN Authors a ON b.author_id = a.author_id
JOIN Categories c ON b.category_id = c.category_id
ORDER BY b.book_id;

-- Q2: Search books by title using LIKE
SELECT book_id, title, total_copies, available_copies
FROM Books
WHERE title LIKE '%Clean%';

-- Q3: Insert a new book
INSERT INTO Books (book_id, title, author_id, category_id, total_copies, available_copies)
VALUES (12, 'Designing Data-Intensive Apps', 2, 2, 3, 3);

-- Q4: Insert a new member
INSERT INTO Members (member_id, name, email, phone, join_date)
VALUES (7, 'Vikram Joshi', 'vikram.joshi@college.edu', '9876543207', CURDATE());

-- Q5: Update a member's phone number
UPDATE Members
SET phone = '9998887776'
WHERE member_id = 7;

-- Q6: Delete the temporary book and member records
DELETE FROM Books WHERE book_id = 12;
DELETE FROM Members WHERE member_id = 7;

-- Q7: Duplicate email test (run this commented line ALONE to see the UNIQUE error)
-- INSERT INTO Members (member_id, name, email, phone, join_date) VALUES (8, 'Test User', 'aarav.sharma@college.edu', '9876543299', CURDATE());

-- Q8: Issue book and return book as transactions
START TRANSACTION;
INSERT INTO Issues (member_id, book_id, issue_date, due_date, return_date)
VALUES (6, 8, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 14 DAY), NULL);
UPDATE Books SET available_copies = available_copies - 1 WHERE book_id = 8;
COMMIT;

START TRANSACTION;
UPDATE Issues
SET return_date = CURDATE()
WHERE member_id = 6 AND book_id = 8 AND return_date IS NULL;
UPDATE Books SET available_copies = available_copies + 1 WHERE book_id = 8;
COMMIT;

-- Q9: Stored procedures IssueBook and ReturnBook with validation checks and CALL tests
DELIMITER //
CREATE PROCEDURE IssueBook(IN p_member_id INT, IN p_book_id INT)
BEGIN
    DECLARE v_member_exists INT DEFAULT 0;
    DECLARE v_book_exists INT DEFAULT 0;
    DECLARE v_avail INT DEFAULT 0;
    DECLARE v_already_held INT DEFAULT 0;

    SELECT COUNT(*) INTO v_member_exists FROM Members WHERE member_id = p_member_id;
    SELECT COUNT(*) INTO v_book_exists FROM Books WHERE book_id = p_book_id;

    IF v_member_exists = 0 THEN
        SELECT 'Error: Member does not exist' AS status;
    ELSEIF v_book_exists = 0 THEN
        SELECT 'Error: Book does not exist' AS status;
    ELSE
        SELECT available_copies INTO v_avail FROM Books WHERE book_id = p_book_id;
        SELECT COUNT(*) INTO v_already_held
        FROM Issues
        WHERE member_id = p_member_id AND book_id = p_book_id AND return_date IS NULL;

        IF v_already_held > 0 THEN
            SELECT 'Error: Member already holds this book' AS status;
        ELSEIF v_avail <= 0 THEN
            SELECT 'Error: No copies available' AS status;
        ELSE
            INSERT INTO Issues (member_id, book_id, issue_date, due_date, return_date)
            VALUES (p_member_id, p_book_id, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 14 DAY), NULL);
            UPDATE Books SET available_copies = available_copies - 1 WHERE book_id = p_book_id;
            SELECT 'Success: Book issued' AS status;
        END IF;
    END IF;
END //

CREATE PROCEDURE ReturnBook(IN p_member_id INT, IN p_book_id INT)
BEGIN
    DECLARE v_issue_id INT DEFAULT NULL;

    SELECT issue_id INTO v_issue_id
    FROM Issues
    WHERE member_id = p_member_id AND book_id = p_book_id AND return_date IS NULL
    LIMIT 1;

    IF v_issue_id IS NULL THEN
        SELECT 'Error: No active issue found for this member and book' AS status;
    ELSE
        UPDATE Issues SET return_date = CURDATE() WHERE issue_id = v_issue_id;
        UPDATE Books SET available_copies = available_copies + 1 WHERE book_id = p_book_id;
        SELECT 'Success: Book returned' AS status;
    END IF;
END //
DELIMITER ;

-- Test IssueBook: success, missing book, no copies left (book 9), already held (member 1, book 4)
CALL IssueBook(6, 1);
CALL IssueBook(6, 99);
CALL IssueBook(6, 9);
CALL IssueBook(1, 4);

-- Test ReturnBook: success and failure
CALL ReturnBook(6, 1);
CALL ReturnBook(6, 1);

-- Q10: Most borrowed books
SELECT b.book_id, b.title, COUNT(i.issue_id) AS borrow_count
FROM Books b
JOIN Issues i ON b.book_id = i.book_id
GROUP BY b.book_id, b.title
ORDER BY borrow_count DESC;

-- Q11: Category-wise borrowing (3-table JOIN)
SELECT c.category_name, COUNT(i.issue_id) AS total_borrows
FROM Categories c
JOIN Books b ON c.category_id = b.category_id
JOIN Issues i ON b.book_id = i.book_id
GROUP BY c.category_id, c.category_name
ORDER BY total_borrows DESC;

-- Q12: Books never borrowed
SELECT book_id, title
FROM Books
WHERE book_id NOT IN (
    SELECT DISTINCT book_id FROM Issues WHERE book_id IS NOT NULL
);

-- Q13: Members with above-average borrowing (subquery inside HAVING)
SELECT m.member_id, m.name, COUNT(i.issue_id) AS total_borrows
FROM Members m
JOIN Issues i ON m.member_id = i.member_id
GROUP BY m.member_id, m.name
HAVING COUNT(i.issue_id) > (
    SELECT AVG(borrow_count)
    FROM (
        SELECT COUNT(i2.issue_id) AS borrow_count
        FROM Members m2
        LEFT JOIN Issues i2 ON m2.member_id = i2.member_id
        GROUP BY m2.member_id
    ) AS avg_table
);

-- Q14: Overdue books with days late and fine (Rs. 5 per day)
SELECT i.issue_id, m.name AS member_name, b.title,
       i.due_date,
       DATEDIFF(CURDATE(), i.due_date) AS days_late,
       DATEDIFF(CURDATE(), i.due_date) * 5 AS fine_rs
FROM Issues i
JOIN Members m ON i.member_id = m.member_id
JOIN Books b ON i.book_id = b.book_id
WHERE i.return_date IS NULL AND i.due_date < CURDATE()
ORDER BY days_late DESC;

-- Q15: Books currently issued
SELECT i.issue_id, m.name AS member_name, b.title, i.issue_date, i.due_date
FROM Issues i
JOIN Members m ON i.member_id = m.member_id
JOIN Books b ON i.book_id = b.book_id
WHERE i.return_date IS NULL
ORDER BY i.due_date;

-- Q16: Borrowing history of one member
SET @mid = 1;
SELECT i.issue_id, b.title, i.issue_date, i.due_date, i.return_date
FROM Issues i
JOIN Books b ON i.book_id = b.book_id
WHERE i.member_id = @mid
ORDER BY i.issue_date DESC;

-- Q17: Books per author
SELECT a.author_id, a.author_name, COUNT(b.book_id) AS total_books
FROM Authors a
LEFT JOIN Books b ON a.author_id = b.author_id
GROUP BY a.author_id, a.author_name
ORDER BY total_books DESC;

-- Q18: Dashboard totals
SELECT
    (SELECT COUNT(*) FROM Books) AS total_books,
    (SELECT SUM(total_copies) FROM Books) AS total_copies,
    (SELECT SUM(available_copies) FROM Books) AS available_copies,
    (SELECT COUNT(*) FROM Members) AS total_members,
    (SELECT COUNT(*) FROM Issues) AS total_issues,
    (SELECT COUNT(*) FROM Issues WHERE return_date IS NULL) AS currently_issued;

-- Q19: VIEW for popular books
CREATE OR REPLACE VIEW v_popular_books AS
SELECT b.book_id, b.title, a.author_name, c.category_name,
       COUNT(i.issue_id) AS borrow_count
FROM Books b
JOIN Authors a ON b.author_id = a.author_id
JOIN Categories c ON b.category_id = c.category_id
LEFT JOIN Issues i ON b.book_id = i.book_id
GROUP BY b.book_id, b.title, a.author_name, c.category_name
ORDER BY borrow_count DESC;

SELECT * FROM v_popular_books;

-- Q20: Recommendation 1 - books read by similar members, not yet read by @mid
SET @mid = 1;
SELECT b.book_id, b.title, COUNT(DISTINCT i2.member_id) AS similar_member_count
FROM Issues i1
JOIN Issues i2 ON i1.book_id = i2.book_id AND i1.member_id <> i2.member_id
JOIN Issues i3 ON i2.member_id = i3.member_id
JOIN Books b ON i3.book_id = b.book_id
WHERE i1.member_id = @mid
  AND i3.book_id NOT IN (
      SELECT book_id FROM Issues WHERE member_id = @mid
  )
GROUP BY b.book_id, b.title
ORDER BY similar_member_count DESC;

-- Q21: Recommendation 2 - popular books in @mid's favourite category, not yet read
SET @mid = 1;
SELECT b.book_id, b.title, c.category_name, COUNT(i.issue_id) AS popularity
FROM Books b
JOIN Categories c ON b.category_id = c.category_id
LEFT JOIN Issues i ON b.book_id = i.book_id
WHERE b.category_id = (
    SELECT b2.category_id
    FROM Issues i2
    JOIN Books b2 ON i2.book_id = b2.book_id
    WHERE i2.member_id = @mid
    GROUP BY b2.category_id
    ORDER BY COUNT(*) DESC
    LIMIT 1
)
AND b.book_id NOT IN (
    SELECT book_id FROM Issues WHERE member_id = @mid
)
GROUP BY b.book_id, b.title, c.category_name
ORDER BY popularity DESC;
