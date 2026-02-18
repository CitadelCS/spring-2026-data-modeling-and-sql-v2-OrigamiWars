CREATE SCHEMA IF NOT EXISTS library;

CREATE TABLE IF NOT EXISTS library.library_branch--
(
    branch_id serial PRIMARY KEY,
    branch_name VARCHAR(255) NOT NULL,
    address VARCHAR(255)
);
ALTER SEQUENCE library.library_branch_branch_id_seq
RESTART WITH 10738
INCREMENT BY 13;

CREATE TABLE IF NOT EXISTS library.borrower--
(
    card_no serial PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    address VARCHAR(255),
    phone VARCHAR(255)
);
ALTER SEQUENCE library.borrower_card_no_seq
    RESTART WITH 091803
        INCREMENT BY 17;

CREATE TABLE IF NOT EXISTS library.publisher (--
    name VARCHAR(255) PRIMARY KEY,
    address VARCHAR(255),
    phone VARCHAR(255)
    );

CREATE TABLE IF NOT EXISTS library.book--
(
    book_id serial PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    publisher_name VARCHAR(255),
    FOREIGN KEY(publisher_name)
        REFERENCES library.publisher(name)
);
ALTER SEQUENCE library.book_book_id_seq
    RESTART WITH 10002
        INCREMENT BY 3;

CREATE TABLE IF NOT EXISTS library.book_authors--
(
    book_id INT NOT NULL,
    FOREIGN KEY(book_id)
        REFERENCES library.book(book_id),
    author_name VARCHAR(255) NOT NULL,
    PRIMARY KEY(book_id, author_name)
    );

CREATE TABLE IF NOT EXISTS library.book_copies--
(
    book_id INT,
    branch_id INT,
    no_of_copies INT,
    PRIMARY KEY(book_id, branch_id),
    FOREIGN KEY(book_id)
        REFERENCES library.book(book_id),
    FOREIGN KEY(branch_id)
        REFERENCES library.library_branch(branch_id)
);

CREATE TABLE IF NOT EXISTS library.book_loans
(
    book_id INT,
    branch_id INT,
    card_no INT,
    date_out DATE NOT NULL,
    due_date DATE NOT NULL,
    PRIMARY KEY(book_id, branch_id, card_no),
    FOREIGN KEY(book_id)
        REFERENCES library.book(book_id),
    FOREIGN KEY(branch_id)
        REFERENCES library.library_branch(branch_id),
    FOREIGN KEY(card_no)
        REFERENCES library.borrower(card_no)
);

