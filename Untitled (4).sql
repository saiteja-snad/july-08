CREATE TABLE "roles" (
  "role_id" integer PRIMARY KEY,
  "role_name" varchar UNIQUE
);

CREATE TABLE "users" (
  "user_id" integer PRIMARY KEY,
  "username" varchar UNIQUE,
  "email" varchar UNIQUE,
  "password_hash" varchar,
  "role_id" integer,
  "is_active" boolean DEFAULT true,
  "created_at" timestamp DEFAULT (CURRENT_TIMESTAMP)
);

CREATE TABLE "departments" (
  "department_id" integer PRIMARY KEY,
  "department_name" varchar UNIQUE,
  "department_code" varchar UNIQUE
);

CREATE TABLE "job_positions" (
  "position_id" integer PRIMARY KEY,
  "position_title" varchar,
  "department_id" integer,
  "min_salary" decimal,
  "max_salary" decimal
);

CREATE TABLE "employees" (
  "employee_id" integer PRIMARY KEY,
  "user_id" integer UNIQUE,
  "employee_code" varchar UNIQUE,
  "first_name" varchar,
  "last_name" varchar,
  "gender" varchar,
  "date_of_birth" date,
  "email" varchar UNIQUE,
  "phone" varchar,
  "address_line1" varchar,
  "address_line2" varchar,
  "city" varchar,
  "state" varchar,
  "postal_code" varchar,
  "hire_date" date,
  "employment_status" varchar DEFAULT 'Active',
  "department_id" integer,
  "position_id" integer,
  "manager_id" integer,
  "basic_salary" decimal
);

CREATE TABLE "attendance" (
  "attendance_id" integer PRIMARY KEY,
  "employee_id" integer,
  "attendance_date" date,
  "check_in_time" time,
  "check_out_time" time,
  "status" varchar
);

CREATE TABLE "leave_types" (
  "leave_type_id" integer PRIMARY KEY,
  "leave_type_name" varchar UNIQUE,
  "default_days_per_year" integer
);

CREATE TABLE "leave_balances" (
  "leave_balance_id" integer PRIMARY KEY,
  "employee_id" integer,
  "leave_type_id" integer,
  "year" integer,
  "total_days" integer,
  "used_days" integer DEFAULT 0,
  "remaining_days" integer
);

CREATE TABLE "leave_requests" (
  "leave_request_id" integer PRIMARY KEY,
  "employee_id" integer,
  "leave_type_id" integer,
  "start_date" date,
  "end_date" date,
  "total_days" integer,
  "reason" varchar,
  "request_status" varchar DEFAULT 'Pending',
  "approved_by" integer,
  "applied_at" timestamp DEFAULT (CURRENT_TIMESTAMP)
);

CREATE TABLE "payrolls" (
  "payroll_id" integer PRIMARY KEY,
  "employee_id" integer,
  "payroll_month" integer,
  "payroll_year" integer,
  "basic_salary" decimal,
  "total_allowances" decimal DEFAULT 0,
  "total_deductions" decimal DEFAULT 0,
  "net_salary" decimal,
  "payment_date" date,
  "payroll_status" varchar DEFAULT 'Draft'
);

CREATE TABLE "salary_components" (
  "component_id" integer PRIMARY KEY,
  "component_name" varchar UNIQUE,
  "component_type" varchar
);

CREATE TABLE "payroll_components" (
  "payroll_component_id" integer PRIMARY KEY,
  "payroll_id" integer,
  "component_id" integer,
  "amount" decimal
);

CREATE TABLE "performance_reviews" (
  "review_id" integer PRIMARY KEY,
  "employee_id" integer,
  "reviewer_id" integer,
  "review_date" date,
  "rating" decimal,
  "comments" varchar
);

COMMENT ON TABLE "job_positions" IS 'Composite unique key on (position_title, department_id)';

COMMENT ON TABLE "attendance" IS 'Composite unique key on (employee_id, attendance_date)';

COMMENT ON TABLE "leave_balances" IS 'Composite unique key on (employee_id, leave_type_id, year)';

COMMENT ON TABLE "payrolls" IS 'Composite unique key on (employee_id, payroll_month, payroll_year)';

ALTER TABLE "users" ADD FOREIGN KEY ("role_id") REFERENCES "roles" ("role_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "job_positions" ADD FOREIGN KEY ("department_id") REFERENCES "departments" ("department_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "users" ADD FOREIGN KEY ("user_id") REFERENCES "employees" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "employees" ADD FOREIGN KEY ("department_id") REFERENCES "departments" ("department_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "employees" ADD FOREIGN KEY ("position_id") REFERENCES "job_positions" ("position_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "employees" ADD FOREIGN KEY ("manager_id") REFERENCES "employees" ("employee_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "attendance" ADD FOREIGN KEY ("employee_id") REFERENCES "employees" ("employee_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "leave_balances" ADD FOREIGN KEY ("employee_id") REFERENCES "employees" ("employee_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "leave_balances" ADD FOREIGN KEY ("leave_type_id") REFERENCES "leave_types" ("leave_type_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "leave_requests" ADD FOREIGN KEY ("employee_id") REFERENCES "employees" ("employee_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "leave_requests" ADD FOREIGN KEY ("leave_type_id") REFERENCES "leave_types" ("leave_type_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "leave_requests" ADD FOREIGN KEY ("approved_by") REFERENCES "employees" ("employee_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payrolls" ADD FOREIGN KEY ("employee_id") REFERENCES "employees" ("employee_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payroll_components" ADD FOREIGN KEY ("payroll_id") REFERENCES "payrolls" ("payroll_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payroll_components" ADD FOREIGN KEY ("component_id") REFERENCES "salary_components" ("component_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "performance_reviews" ADD FOREIGN KEY ("employee_id") REFERENCES "employees" ("employee_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "performance_reviews" ADD FOREIGN KEY ("reviewer_id") REFERENCES "employees" ("employee_id") DEFERRABLE INITIALLY IMMEDIATE;

-- Defer constraint checking for INSERT
BEGIN;
SET CONSTRAINTS ALL DEFERRED;

INSERT INTO "roles" ("role_id", "role_name")
VALUES
  (1, 'HR Manager'),
  (2, 'Employee');
INSERT INTO "users" ("user_id", "username", "email", "role_id")
VALUES
  (10, 'sarah_hr', 'sarah.hr@company.com', 1),
  (11, 'john_dev', 'john.doe@company.com', 2);
INSERT INTO "departments" ("department_id", "department_name", "department_code")
VALUES
  (1, 'Human Resources', 'HR'),
  (2, 'Engineering', 'ENG');
INSERT INTO "job_positions" ("position_id", "position_title", "department_id", "min_salary", "max_salary")
VALUES
  (101, 'HR Generalist', 1, 45000, 65000),
  (102, 'Software Engineer', 2, 60000, 95000);
INSERT INTO "employees" ("employee_id", "user_id", "employee_code", "first_name", "last_name", "gender", "email", "hire_date", "department_id", "position_id", "basic_salary")
VALUES
  (1, 10, 'EMP-001', 'Sarah', 'Connor', 'Female', 'sarah.hr@company.com', '2026-01-15', 1, 101, 55000),
  (2, 11, 'EMP-002', 'John', 'Doe', 'Male', 'john.doe@company.com', '2026-03-01', 2, 102, 70000);
INSERT INTO "leave_types" ("leave_type_id", "leave_type_name", "default_days_per_year")
VALUES
  (1, 'Annual Leave', 15),
  (2, 'Sick Leave', 10);
INSERT INTO "leave_balances" ("leave_balance_id", "employee_id", "leave_type_id", "year", "total_days", "remaining_days")
VALUES
  (501, 2, 1, 2026, 15, 15);
INSERT INTO "attendance" ("attendance_id", "employee_id", "attendance_date", "check_in_time", "check_out_time", "status")
VALUES
  (901, 2, '2026-07-08', '09:00:00', '18:00:00', 'Present');
INSERT INTO "payrolls" ("payroll_id", "employee_id", "payroll_month", "payroll_year", "basic_salary", "net_salary", "payroll_status")
VALUES
  (301, 2, 6, 2026, 70000, 70000, 'Paid');

SET CONSTRAINTS ALL IMMEDIATE;
COMMIT;