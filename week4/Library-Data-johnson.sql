--branch borrower publisher book author bookcopies bookloans

INSERT INTO library.library_branch(branch_name, address)
VALUES ('West Branch', '123 West Way'),
       ('North Branch', '456 North Nook'),
       ('East Branch', '789 East Edge');

INSERT INTO library.borrower(name, address, phone)
VALUES ('Henry', '5928 Waxy Road', '938-247-1359'),
       ('Mack', '4949 Cougar Way', '800-867-5309'),
       ('Cindy', '3881 Snitches Ditch', '507-389-9131');

INSERT INTO library.publisher(name, address, phone)
VALUES  ('Pingueen', '482 Arctic Ave.', '800-449-2738'),
        ('Scholastic Inc', '123 Smarty Ln', '306-193-3850'),
        ('Abeka', '7309 Meanieville Ct', '501-861-8662');

INSERT INTO library.book(title, publisher_name)
VALUES( 'Mortal Engines',  'Scholastic Inc'),
      ('Boring Ol Book :(', 'Abeka'),
      ('Jorge hears a what', 'Pingueen');




INSERT INTO library.book_authors(book_id, author_name)
VALUES (10002, 'Willliam Shakypears'),
       (10005, 'Quaint Little Goat'),
       (10008, 'Mr. Pansy Himself');

INSERT INTO library.book_copies(book_id, branch_id, no_of_copies)
VALUES (10002, 10738, 13),
       (10005, 10751, 4),
       (10008, 10764, 3892);


INSERT INTO library.book_loans(book_id, branch_id, card_no, date_out, due_date)
VALUES (10002, 10738, 91803, '2026-02-17', '2026-03-17'),
       (10005, 10751, 91820, '2026-01-30', '2026-02-02'),
       (10008, 10764, 91837, '2025-04-21', '2026-04-22');


--DROP SCHEMA library CASCADE;
