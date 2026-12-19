-- Sample data for the Library Management System.
-- Run after schema.sql.

INSERT INTO members (first_name, last_name, email, phone, joined_on) VALUES
('Aylin', 'Demir', 'aylin.demir@example.com', '+90 555 100 1001', '2026-09-10'),
('Emre', 'Kaya', 'emre.kaya@example.com', '+90 555 100 1002', '2026-09-15'),
('Sara', 'Yilmaz', 'sara.yilmaz@example.com', '+90 555 100 1003', '2026-10-01'),
('Omar', 'Hassan', 'omar.hassan@example.com', '+90 555 100 1004', '2026-10-12'),
('Mina', 'Celik', 'mina.celik@example.com', '+90 555 100 1005', '2026-11-03'),
('Deniz', 'Arslan', 'deniz.arslan@example.com', '+90 555 100 1006', '2026-11-20');

INSERT INTO librarians (first_name, last_name, email, hired_on) VALUES
('Zeynep', 'Acar', 'zeynep.acar@library.example', '2024-03-01'),
('Can', 'Yildiz', 'can.yildiz@library.example', '2025-06-15');

INSERT INTO categories (category_name, description) VALUES
('Computer Science', 'Programming, databases and computing'),
('Literature', 'Fiction and literary works'),
('Science', 'Natural and applied sciences'),
('History', 'Historical studies and biographies'),
('Business', 'Management, finance and entrepreneurship');

INSERT INTO authors (first_name, last_name, country) VALUES
('Robert', 'Martin', 'United States'),
('Andrew', 'Tanenbaum', 'Netherlands'),
('Jane', 'Austen', 'United Kingdom'),
('Yuval Noah', 'Harari', 'Israel'),
('Stephen', 'Hawking', 'United Kingdom'),
('Thomas', 'H. Cormen', 'United States');

INSERT INTO books (category_id, isbn, title, publisher, publication_year, total_copies, available_copies) VALUES
(1, '9780132350884', 'Clean Code', 'Prentice Hall', 2008, 4, 3),
(1, '9780134294166', 'The Art of Computer Programming', 'Addison-Wesley', 2018, 3, 3),
(2, '9780141439518', 'Pride and Prejudice', 'Penguin Classics', 1813, 5, 4),
(4, '9780062316097', 'Sapiens', 'Harper', 2011, 4, 2),
(3, '9780553380163', 'A Brief History of Time', 'Bantam', 1988, 2, 2),
(1, '9780262033848', 'Introduction to Algorithms', 'MIT Press', 2009, 3, 2),
(5, '9780134494166', 'The Personal MBA', 'Portfolio', 2010, 2, 2),
(2, '9780140449266', 'The Odyssey', 'Penguin Classics', 1996, 3, 3);

INSERT INTO book_authors (book_id, author_id) VALUES
(1, 1), (2, 2), (3, 3), (4, 4), (5, 5), (6, 6), (8, 3);

INSERT INTO loans (book_id, member_id, librarian_id, borrowed_at, due_date, returned_at, loan_status) VALUES
(1, 1, 1, CURRENT_DATE - 20, CURRENT_DATE - 6, NULL, 'active'),
(3, 2, 2, CURRENT_DATE - 12, CURRENT_DATE + 2, NULL, 'active'),
(4, 3, 1, CURRENT_DATE - 30, CURRENT_DATE - 16, CURRENT_DATE - 10, 'returned'),
(6, 4, 2, CURRENT_DATE - 8, CURRENT_DATE + 6, NULL, 'active'),
(5, 5, 1, CURRENT_DATE - 25, CURRENT_DATE - 11, CURRENT_DATE - 13, 'returned'),
(1, 6, 2, CURRENT_DATE - 3, CURRENT_DATE + 11, NULL, 'active');

INSERT INTO reservations (book_id, member_id, reservation_status) VALUES
(4, 1, 'waiting'),
(1, 2, 'waiting'),
(6, 5, 'waiting'),
(5, 3, 'cancelled');

INSERT INTO fines (loan_id, amount, issued_on, paid_on, fine_status) VALUES
(3, 6.00, CURRENT_DATE - 10, NULL, 'unpaid'),
(5, 4.00, CURRENT_DATE - 13, CURRENT_DATE - 5, 'paid');

-- DML examples: update and delete.
UPDATE members
SET phone = '+90 555 100 1099'
WHERE email = 'aylin.demir@example.com';

UPDATE reservations
SET reservation_status = 'cancelled'
WHERE book_id = 5 AND member_id = 3 AND reservation_status = 'cancelled';

-- Demonstration DELETE: remove a cancelled reservation.
DELETE FROM reservations
WHERE book_id = 5 AND member_id = 3 AND reservation_status = 'cancelled';
