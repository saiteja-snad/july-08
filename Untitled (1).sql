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

CREATE TABLE "departments" (
  "department_id" integer PRIMARY KEY,
  "department_name" varchar UNIQUE,
  "hod_name" varchar
);

CREATE TABLE "classes" (
  "class_id" integer PRIMARY KEY,
  "class_name" varchar,
  "section_name" varchar,
  "department_id" integer
);

CREATE TABLE "students" (
  "student_id" integer PRIMARY KEY,
  "student_code" varchar UNIQUE,
  "user_id" integer UNIQUE,
  "first_name" varchar,
  "last_name" varchar,
  "dob" date,
  "gender" varchar,
  "phone" varchar,
  "email" varchar UNIQUE,
  "address" text,
  "admission_date" date,
  "class_id" integer,
  "status" varchar DEFAULT 'ACTIVE'
);

CREATE TABLE "courses" (
  "course_id" integer PRIMARY KEY,
  "course_code" varchar UNIQUE,
  "course_name" varchar,
  "description" text,
  "credits" integer,
  "department_id" integer
);

CREATE TABLE "enrollments" (
  "enrollment_id" integer PRIMARY KEY,
  "student_id" integer,
  "course_id" integer,
  "academic_year" varchar,
  "semester" varchar,
  "enrollment_date" date,
  "status" varchar DEFAULT 'ENROLLED'
);

CREATE TABLE "attendance" (
  "attendance_id" integer PRIMARY KEY,
  "student_id" integer,
  "course_id" integer,
  "attendance_date" date,
  "status" varchar DEFAULT 'PRESENT',
  "marked_by" integer
);

CREATE TABLE "exams" (
  "exam_id" integer PRIMARY KEY,
  "exam_name" varchar,
  "course_id" integer,
  "exam_date" date,
  "total_marks" integer
);

CREATE TABLE "results" (
  "result_id" integer PRIMARY KEY,
  "exam_id" integer,
  "student_id" integer,
  "marks_obtained" decimal,
  "grade" varchar,
  "remarks" varchar,
  "published_at" timestamp
);

CREATE TABLE "fees" (
  "fee_id" integer PRIMARY KEY,
  "student_id" integer,
  "fee_type" varchar,
  "amount" decimal,
  "due_date" date,
  "paid_amount" decimal DEFAULT 0,
  "status" varchar DEFAULT 'PENDING',
  "created_at" timestamp
);

COMMENT ON COLUMN "users"."username" IS 'Indexed';

ALTER TABLE "users" ADD FOREIGN KEY ("role_id") REFERENCES "roles" ("role_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "classes" ADD FOREIGN KEY ("department_id") REFERENCES "departments" ("department_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "students" ADD FOREIGN KEY ("class_id") REFERENCES "classes" ("class_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "users" ADD FOREIGN KEY ("user_id") REFERENCES "students" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "courses" ADD FOREIGN KEY ("department_id") REFERENCES "departments" ("department_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "enrollments" ADD FOREIGN KEY ("student_id") REFERENCES "students" ("student_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "enrollments" ADD FOREIGN KEY ("course_id") REFERENCES "courses" ("course_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "attendance" ADD FOREIGN KEY ("student_id") REFERENCES "students" ("student_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "attendance" ADD FOREIGN KEY ("course_id") REFERENCES "courses" ("course_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "attendance" ADD FOREIGN KEY ("marked_by") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "exams" ADD FOREIGN KEY ("course_id") REFERENCES "courses" ("course_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "results" ADD FOREIGN KEY ("exam_id") REFERENCES "exams" ("exam_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "results" ADD FOREIGN KEY ("student_id") REFERENCES "students" ("student_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "fees" ADD FOREIGN KEY ("student_id") REFERENCES "students" ("student_id") DEFERRABLE INITIALLY IMMEDIATE;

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
  (11, 'john_librarian', 'hash_string_11', 'john@library.com', 3, 'ACTIVE'),
  (12, 'alice_admin', 'hash_string_12', 'alice@library.com', 1, 'ACTIVE');
INSERT INTO "departments" ("department_id", "department_name", "hod_name")
VALUES
  (1, 'Computer Science', 'Dr. Alan Turing'),
  (2, 'Mechanical Engineering', 'Dr. Nikola Tesla');
INSERT INTO "classes" ("class_id", "class_name", "section_name", "department_id")
VALUES
  (10, 'CS-Year 1', 'Section A', 1),
  (11, 'ME-Year 1', 'Section B', 2);
INSERT INTO "students" ("student_id", "student_code", "user_id", "first_name", "last_name", "email", "class_id", "status")
VALUES
  (1, 'STU-2026-001', 12, 'Robert', 'Downey', 'robert@academy.com', 1, 'ACTIVE'),
  (2, 'STU-2026-002', NULL, 'Emma', 'Watson', 'emma@academy.com', 1, 'ACTIVE');
INSERT INTO "courses" ("course_id", "course_code", "course_name", "credits", "department_id")
VALUES
  (50, 'CS-101', 'Introduction to Programming', 4, 1),
  (51, 'ME-101', 'Engineering Mechanics', 3, 2);
INSERT INTO "enrollments" ("enrollment_id", "student_id", "course_id", "academic_year", "semester", "enrollment_date", "status")
VALUES
  (601, 1, 50, '2026', 'Semester 1', '2026-01-20', 'ENROLLED'),
  (602, 2, 50, '2026', 'Semester 1', '2026-01-22', 'ENROLLED');
INSERT INTO "attendance" ("attendance_id", "student_id", "course_id", "attendance_date", "status", "marked_by")
VALUES
  (701, 1, 50, '2026-07-08', 'PRESENT', 11),
  (702, 2, 50, '2026-07-08', 'ABSENT', 11);
INSERT INTO "exams" ("exam_id", "exam_name", "course_id", "exam_date", "total_marks")
VALUES
  (81, 'Midterm Exam', 50, '2026-03-15', 100);
INSERT INTO "results" ("result_id", "exam_id", "student_id", "marks_obtained", "grade")
VALUES
  (901, 81, 1, 88.5, 'A');
INSERT INTO "fees" ("fee_id", "student_id", "fee_type", "amount", "due_date", "paid_amount", "status")
VALUES
  (4001, 1, 'Tuition Fee', 1500, '2026-08-01', 500, 'PARTIAL'),
  (4002, 2, 'Library Fee', 50, '2026-08-01', 0, 'PENDING');

SET CONSTRAINTS ALL IMMEDIATE;
COMMIT;