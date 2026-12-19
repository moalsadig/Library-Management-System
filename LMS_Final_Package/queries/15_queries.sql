-- 15 SQL queries for the Library Management System
-- Run after schema.sql and insert_data.sql.

-- Q1. List all books with their category.
SELECT b.book_id, b.title, b.isbn, c.category_name, b.available_copies
FROM books b JOIN categories c ON c.category_id = b.category_id
ORDER BY b.title;

-- Q2. List each book with its author(s) (many-to-many join).
SELECT b.title, CONCAT(a.first_name, ' ', a.last_name) AS author_name
FROM books b
JOIN book_authors ba ON ba.book_id = b.book_id
JOIN authors a ON a.author_id = ba.author_id
ORDER BY b.title, author_name;

-- Q3. Show active loans with member and book details.
SELECT l.loan_id, CONCAT(m.first_name, ' ', m.last_name) AS member_name,
       b.title, l.borrowed_at, l.due_date
FROM loans l
JOIN members m ON m.member_id = l.member_id
JOIN books b ON b.book_id = l.book_id
WHERE l.loan_status = 'active'
ORDER BY l.due_date;

-- Q4. Find overdue active loans using date functions.
SELECT l.loan_id, m.email, b.title, l.due_date,
       CURRENT_DATE - l.due_date AS days_overdue
FROM loans l
JOIN members m ON m.member_id = l.member_id
JOIN books b ON b.book_id = l.book_id
WHERE l.loan_status = 'active' AND l.due_date < CURRENT_DATE
ORDER BY days_overdue DESC;

-- Q5. Count books in each category.
SELECT c.category_name, COUNT(b.book_id) AS number_of_titles
FROM categories c
LEFT JOIN books b ON b.category_id = c.category_id
GROUP BY c.category_id, c.category_name
ORDER BY number_of_titles DESC, c.category_name;

-- Q6. Calculate average number of copies per category.
SELECT c.category_name, ROUND(AVG(b.total_copies), 2) AS avg_copies
FROM categories c
JOIN books b ON b.category_id = c.category_id
GROUP BY c.category_name
ORDER BY avg_copies DESC;

-- Q7. Show members who have borrowed more than one book (HAVING).
SELECT m.member_id, CONCAT(m.first_name, ' ', m.last_name) AS member_name,
       COUNT(l.loan_id) AS total_loans
FROM members m JOIN loans l ON l.member_id = m.member_id
GROUP BY m.member_id, m.first_name, m.last_name
HAVING COUNT(l.loan_id) > 1
ORDER BY total_loans DESC;

-- Q8. Find books that have never been borrowed (NOT EXISTS subquery).
SELECT b.book_id, b.title
FROM books b
WHERE NOT EXISTS (SELECT 1 FROM loans l WHERE l.book_id = b.book_id)
ORDER BY b.title;

-- Q9. Find books with availability above the overall average.
SELECT title, available_copies
FROM books
WHERE available_copies > (SELECT AVG(available_copies) FROM books)
ORDER BY available_copies DESC;

-- Q10. Calculate total unpaid fines.
SELECT COALESCE(SUM(amount), 0) AS total_unpaid_fines
FROM fines
WHERE fine_status = 'unpaid';

-- Q11. Display reservation queue with member and book names.
SELECT r.reservation_id, b.title,
       CONCAT(m.first_name, ' ', m.last_name) AS member_name,
       r.reserved_at, r.reservation_status
FROM reservations r
JOIN books b ON b.book_id = r.book_id
JOIN members m ON m.member_id = r.member_id
WHERE r.reservation_status = 'waiting'
ORDER BY r.reserved_at;

-- Q12. Show the number of loans handled by each librarian.
SELECT lb.librarian_id, CONCAT(lb.first_name, ' ', lb.last_name) AS librarian_name,
       COUNT(l.loan_id) AS loans_handled
FROM librarians lb
LEFT JOIN loans l ON l.librarian_id = lb.librarian_id
GROUP BY lb.librarian_id, lb.first_name, lb.last_name
ORDER BY loans_handled DESC;

-- Q13. Search book titles using a string function (case-insensitive).
SELECT book_id, title, UPPER(title) AS title_uppercase
FROM books
WHERE LOWER(title) LIKE '%history%'
ORDER BY title;

-- Q14. Show monthly loan totals (date function and grouping).
SELECT DATE_TRUNC('month', borrowed_at)::DATE AS loan_month,
       COUNT(*) AS loans_count
FROM loans
GROUP BY DATE_TRUNC('month', borrowed_at)
ORDER BY loan_month;

-- Q15. Show each book's utilization percentage (numeric function).
SELECT title, total_copies, available_copies,
       ROUND(100.0 * (total_copies - available_copies) / NULLIF(total_copies, 0), 2)
           AS utilization_percent
FROM books
ORDER BY utilization_percent DESC, title;
