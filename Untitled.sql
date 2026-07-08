CREATE TABLE "roles" (
  "role_id" integer PRIMARY KEY,
  "role_name" varchar UNIQUE
);

CREATE TABLE "users" (
  "user_id" integer PRIMARY KEY,
  "username" varchar UNIQUE,
  "password_hash" varchar,
  "email" varchar UNIQUE,
  "role_id" integer,
  "status" varchar DEFAULT 'ACTIVE',
  "created_at" timestamp
);

CREATE TABLE "members" (
  "member_id" integer PRIMARY KEY,
  "member_code" varchar UNIQUE,
  "user_id" integer UNIQUE,
  "first_name" varchar,
  "last_name" varchar,
  "phone" varchar,
  "email" varchar UNIQUE,
  "address" text,
  "join_date" date,
  "expiry_date" date,
  "status" varchar DEFAULT 'ACTIVE'
);

CREATE TABLE "authors" (
  "author_id" integer PRIMARY KEY,
  "author_name" varchar
);

CREATE TABLE "publishers" (
  "publisher_id" integer PRIMARY KEY,
  "publisher_name" varchar UNIQUE
);

CREATE TABLE "categories" (
  "category_id" integer PRIMARY KEY,
  "category_name" varchar UNIQUE
);

CREATE TABLE "shelves" (
  "shelf_id" integer PRIMARY KEY,
  "shelf_code" varchar UNIQUE,
  "location_description" varchar
);

CREATE TABLE "books" (
  "book_id" integer PRIMARY KEY,
  "isbn" varchar UNIQUE,
  "title" varchar,
  "edition" varchar,
  "publication_year" integer,
  "publisher_id" integer,
  "category_id" integer,
  "language" varchar,
  "total_pages" integer,
  "description" text
);

CREATE TABLE "book_authors" (
  "book_author_id" integer PRIMARY KEY,
  "book_id" integer,
  "author_id" integer
);

CREATE TABLE "book_copies" (
  "copy_id" integer PRIMARY KEY,
  "book_id" integer,
  "accession_no" varchar UNIQUE,
  "barcode" varchar UNIQUE,
  "shelf_id" integer,
  "acquisition_date" date,
  "price" decimal,
  "status" varchar DEFAULT 'AVAILABLE'
);

CREATE TABLE "loans" (
  "loan_id" integer PRIMARY KEY,
  "copy_id" integer,
  "member_id" integer,
  "issued_by" integer,
  "issue_date" date,
  "due_date" date,
  "return_date" date,
  "renew_count" integer DEFAULT 0,
  "status" varchar DEFAULT 'ISSUED'
);

CREATE TABLE "reservations" (
  "reservation_id" integer PRIMARY KEY,
  "book_id" integer,
  "member_id" integer,
  "reservation_date" date,
  "expiry_date" date,
  "status" varchar DEFAULT 'ACTIVE'
);

CREATE TABLE "fines" (
  "fine_id" integer PRIMARY KEY,
  "loan_id" integer UNIQUE,
  "fine_amount" decimal,
  "reason" varchar,
  "paid_amount" decimal DEFAULT 0,
  "status" varchar DEFAULT 'PENDING',
  "created_at" timestamp
);

COMMENT ON COLUMN "users"."username" IS 'Indexed';

COMMENT ON TABLE "book_authors" IS 'Composite unique key on (book_id, author_id)';

ALTER TABLE "users" ADD FOREIGN KEY ("role_id") REFERENCES "roles" ("role_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "users" ADD FOREIGN KEY ("user_id") REFERENCES "members" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "books" ADD FOREIGN KEY ("publisher_id") REFERENCES "publishers" ("publisher_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "books" ADD FOREIGN KEY ("category_id") REFERENCES "categories" ("category_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "book_authors" ADD FOREIGN KEY ("book_id") REFERENCES "books" ("book_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "book_authors" ADD FOREIGN KEY ("author_id") REFERENCES "authors" ("author_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "book_copies" ADD FOREIGN KEY ("book_id") REFERENCES "books" ("book_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "book_copies" ADD FOREIGN KEY ("shelf_id") REFERENCES "shelves" ("shelf_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "loans" ADD FOREIGN KEY ("copy_id") REFERENCES "book_copies" ("copy_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "loans" ADD FOREIGN KEY ("member_id") REFERENCES "members" ("member_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "loans" ADD FOREIGN KEY ("issued_by") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "reservations" ADD FOREIGN KEY ("book_id") REFERENCES "books" ("book_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "reservations" ADD FOREIGN KEY ("member_id") REFERENCES "members" ("member_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "loans" ADD FOREIGN KEY ("loan_id") REFERENCES "fines" ("loan_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "book_authors" ADD FOREIGN KEY ("book_author_id") REFERENCES "book_authors" ("book_id") DEFERRABLE INITIALLY IMMEDIATE;

-- Defer constraint checking for INSERT
BEGIN;
SET CONSTRAINTS ALL DEFERRED;

INSERT INTO "roles" ("role_id", "role_name")
VALUES
  (1, 'ADMIN'),
  (2, 'RECEPTIONIST'),
  (3, 'LIBRARIAN'),
  (4, 'MEMBER');
INSERT INTO "users" ("user_id", "username", "password_hash", "email", "role_id", "status")
VALUES
  (10, 'Alice_adm', 'hash_string_1', 'alice@library.com', 1, 'ACTIVE'),
  (11, 'Bob_lib', 'hash_string_2', 'bob@library.com', 3, 'ACTIVE'),
  (12, 'Charlie_mem', 'hash_string_3', 'charlie@library.com', 4, 'ACTIVE');
INSERT INTO "members" ("member_id", "member_code", "user_id", "first_name", "last_name", "email", "join_date", "status")
VALUES
  (1, 'MEM-2026-001', 12, 'Charlie', 'Brown', 'charlie@library.com', '2026-01-15', 'ACTIVE'),
  (2, 'MEM-2026-002', NULL, 'Guest', 'Reader', 'guest@library.com', '2026-03-01', 'ACTIVE');
INSERT INTO "authors" ("author_id", "author_name")
VALUES
  (1, 'J.K. Rowling'),
  (2, 'George R.R. Martin');
INSERT INTO "publishers" ("publisher_id", "publisher_name")
VALUES
  (1, 'Bloomsbury Publishing'),
  (2, 'Bantam Books');
INSERT INTO "categories" ("category_id", "category_name")
VALUES
  (1, 'Fantasy'),
  (2, 'Fiction');
INSERT INTO "shelves" ("shelf_id", "shelf_code", "location_description")
VALUES
  (1, 'SH-A1', 'First Floor, Row A, Shelf 1'),
  (2, 'SH-B3', 'Second Floor, Row B, Shelf 3');
INSERT INTO "books" ("book_id", "isbn", "title", "publisher_id", "category_id", "language")
VALUES
  (101, '9780747532699', 'Harry Potter and the Philosophers Stone', 1, 1, 'English'),
  (102, '9780553103540', 'A Game of Thrones', 2, 1, 'English');
INSERT INTO "book_authors" ("book_author_id", "book_id", "author_id")
VALUES
  (1, 101, 1),
  (2, 102, 2);
INSERT INTO "book_copies" ("copy_id", "book_id", "accession_no", "barcode", "shelf_id", "status")
VALUES
  (501, 101, 'ACC-001', 'BAR-HP101', 1, 'AVAILABLE'),
  (502, 101, 'ACC-002', 'BAR-HP102', 1, 'ISSUED'),
  (503, 102, 'ACC-003', 'BAR-GOT201', 2, 'AVAILABLE');
INSERT INTO "loans" ("loan_id", "copy_id", "member_id", "issued_by", "issue_date", "due_date", "status")
VALUES
  (1001, 502, 1, 11, '2026-06-15', '2026-06-29', 'ISSUED'),
  (1002, 501, 2, 11, '2026-05-01', '2026-05-15', 'RETURNED');
INSERT INTO "reservations" ("reservation_id", "book_id", "member_id", "reservation_date", "status")
VALUES
  (2001, 101, 1, '2026-07-01', 'ACTIVE');
INSERT INTO "fines" ("fine_id", "loan_id", "fine_amount", "reason", "paid_amount", "status")
VALUES
  (3001, 1002, 15, 'OVERDUE', 0, 'PENDING');

SET CONSTRAINTS ALL IMMEDIATE;
COMMIT;