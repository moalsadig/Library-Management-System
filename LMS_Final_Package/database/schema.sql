-- Library Management System (PostgreSQL)
-- Run this file first in your PostgreSQL/Supabase SQL editor.

CREATE TABLE members (
    member_id      BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name     VARCHAR(60) NOT NULL,
    last_name      VARCHAR(60) NOT NULL,
    email          VARCHAR(120) NOT NULL UNIQUE,
    phone          VARCHAR(25),
    joined_on      DATE NOT NULL DEFAULT CURRENT_DATE,
    member_status  VARCHAR(15) NOT NULL DEFAULT 'active'
                   CHECK (member_status IN ('active', 'suspended', 'closed'))
);

CREATE TABLE librarians (
    librarian_id  BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name    VARCHAR(60) NOT NULL,
    last_name     VARCHAR(60) NOT NULL,
    email         VARCHAR(120) NOT NULL UNIQUE,
    hired_on      DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE categories (
    category_id   BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name VARCHAR(80) NOT NULL UNIQUE,
    description   VARCHAR(250)
);

CREATE TABLE authors (
    author_id    BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name   VARCHAR(60) NOT NULL,
    last_name    VARCHAR(60) NOT NULL,
    country      VARCHAR(60)
);

CREATE TABLE books (
    book_id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_id      BIGINT NOT NULL REFERENCES categories(category_id)
                     ON UPDATE CASCADE ON DELETE RESTRICT,
    isbn             VARCHAR(20) NOT NULL UNIQUE,
    title            VARCHAR(180) NOT NULL,
    publisher        VARCHAR(120),
    publication_year SMALLINT CHECK (publication_year BETWEEN 1450 AND 2100),
    total_copies     INTEGER NOT NULL DEFAULT 1 CHECK (total_copies >= 0),
    available_copies INTEGER NOT NULL DEFAULT 1
                     CHECK (available_copies >= 0 AND available_copies <= total_copies)
);

-- A book can have multiple authors, and an author can write multiple books.
CREATE TABLE book_authors (
    book_id   BIGINT NOT NULL REFERENCES books(book_id) ON DELETE CASCADE,
    author_id BIGINT NOT NULL REFERENCES authors(author_id) ON DELETE CASCADE,
    PRIMARY KEY (book_id, author_id)
);

CREATE TABLE loans (
    loan_id      BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    book_id      BIGINT NOT NULL REFERENCES books(book_id) ON DELETE RESTRICT,
    member_id    BIGINT NOT NULL REFERENCES members(member_id) ON DELETE RESTRICT,
    librarian_id BIGINT NOT NULL REFERENCES librarians(librarian_id) ON DELETE RESTRICT,
    borrowed_at  DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date     DATE NOT NULL,
    returned_at  DATE,
    loan_status  VARCHAR(15) NOT NULL DEFAULT 'active'
                 CHECK (loan_status IN ('active', 'returned', 'lost')),
    CHECK (due_date >= borrowed_at),
    CHECK (returned_at IS NULL OR returned_at >= borrowed_at),
    CHECK ((loan_status = 'returned' AND returned_at IS NOT NULL)
        OR (loan_status IN ('active', 'lost') AND returned_at IS NULL))
);

CREATE TABLE reservations (
    reservation_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    book_id        BIGINT NOT NULL REFERENCES books(book_id) ON DELETE RESTRICT,
    member_id      BIGINT NOT NULL REFERENCES members(member_id) ON DELETE RESTRICT,
    reserved_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    reservation_status VARCHAR(15) NOT NULL DEFAULT 'waiting'
                       CHECK (reservation_status IN ('waiting', 'fulfilled', 'cancelled')),
    UNIQUE (book_id, member_id, reservation_status)
);

CREATE TABLE fines (
    fine_id     BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    loan_id     BIGINT NOT NULL UNIQUE REFERENCES loans(loan_id) ON DELETE CASCADE,
    amount      NUMERIC(8,2) NOT NULL CHECK (amount >= 0),
    issued_on   DATE NOT NULL DEFAULT CURRENT_DATE,
    paid_on     DATE,
    fine_status VARCHAR(10) NOT NULL DEFAULT 'unpaid'
                CHECK (fine_status IN ('unpaid', 'paid', 'waived')),
    CHECK ((fine_status = 'paid' AND paid_on IS NOT NULL)
        OR (fine_status IN ('unpaid', 'waived') AND paid_on IS NULL))
);

CREATE INDEX idx_books_title ON books(title);
CREATE INDEX idx_loans_member ON loans(member_id);
CREATE INDEX idx_loans_book ON loans(book_id);
CREATE INDEX idx_loans_due_date ON loans(due_date);
CREATE INDEX idx_reservations_status ON reservations(reservation_status);
