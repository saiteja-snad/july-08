CREATE TABLE "roles" (
  "role_id" integer PRIMARY KEY,
  "role_name" varchar UNIQUE,
  "description" varchar
);

CREATE TABLE "users" (
  "user_id" integer PRIMARY KEY,
  "username" varchar UNIQUE,
  "email" varchar UNIQUE,
  "password_hash" varchar,
  "phone" varchar UNIQUE,
  "first_name" varchar,
  "last_name" varchar,
  "role_id" integer,
  "profile_picture" varchar,
  "status" varchar DEFAULT 'ACTIVE',
  "last_login" timestamp,
  "created_at" timestamp DEFAULT (CURRENT_TIMESTAMP),
  "updated_at" timestamp
);

CREATE TABLE "guests" (
  "guest_id" integer PRIMARY KEY,
  "guest_code" varchar UNIQUE,
  "user_id" integer UNIQUE,
  "first_name" varchar,
  "last_name" varchar,
  "email" varchar UNIQUE,
  "phone" varchar UNIQUE,
  "address" text,
  "city" varchar,
  "state" varchar,
  "zip_code" varchar,
  "country" varchar,
  "nationality" varchar,
  "id_type" varchar,
  "id_number" varchar,
  "preferences" text,
  "loyalty_points" integer DEFAULT 0,
  "loyalty_tier" varchar DEFAULT 'BRONZE',
  "total_stays" integer DEFAULT 0,
  "status" varchar DEFAULT 'ACTIVE',
  "created_at" timestamp,
  "updated_at" timestamp
);

CREATE TABLE "room_types" (
  "room_type_id" integer PRIMARY KEY,
  "type_name" varchar UNIQUE,
  "description" text,
  "capacity" integer,
  "base_price" decimal,
  "extra_person_charge" decimal DEFAULT 0,
  "amenities" text,
  "image_url" varchar,
  "status" varchar DEFAULT 'ACTIVE',
  "created_at" timestamp,
  "updated_at" timestamp
);

CREATE TABLE "rooms" (
  "room_id" integer PRIMARY KEY,
  "room_number" varchar UNIQUE,
  "room_type_id" integer,
  "floor" varchar,
  "status" varchar DEFAULT 'AVAILABLE',
  "is_active" boolean DEFAULT true,
  "created_at" timestamp,
  "updated_at" timestamp
);

CREATE TABLE "bookings" (
  "booking_id" integer PRIMARY KEY,
  "booking_number" varchar UNIQUE,
  "guest_id" integer,
  "room_id" integer,
  "check_in_date" date,
  "check_out_date" date,
  "check_in_time" timestamp,
  "check_out_time" timestamp,
  "number_of_guests" integer DEFAULT 1,
  "number_of_adults" integer DEFAULT 1,
  "number_of_children" integer DEFAULT 0,
  "base_price" decimal,
  "total_price" decimal,
  "tax_amount" decimal DEFAULT 0,
  "discount_amount" decimal DEFAULT 0,
  "final_amount" decimal,
  "booking_status" varchar DEFAULT 'PENDING',
  "payment_status" varchar DEFAULT 'PENDING',
  "special_requests" text,
  "booking_source" varchar DEFAULT 'WEBSITE',
  "cancellation_date" timestamp,
  "cancellation_reason" varchar,
  "created_by" integer,
  "created_at" timestamp,
  "updated_at" timestamp
);

CREATE TABLE "booking_guests" (
  "booking_guest_id" integer PRIMARY KEY,
  "booking_id" integer,
  "first_name" varchar,
  "last_name" varchar,
  "age" integer,
  "id_type" varchar,
  "id_number" varchar,
  "created_at" timestamp
);

CREATE TABLE "housekeeping_tasks" (
  "task_id" integer PRIMARY KEY,
  "room_id" integer,
  "assigned_to" integer,
  "task_type" varchar,
  "priority" varchar DEFAULT 'NORMAL',
  "status" varchar DEFAULT 'PENDING',
  "scheduled_date" date,
  "scheduled_time" time,
  "completed_date" timestamp,
  "notes" text,
  "created_by" integer,
  "created_at" timestamp,
  "updated_at" timestamp
);

CREATE TABLE "maintenance_issues" (
  "issue_id" integer PRIMARY KEY,
  "room_id" integer,
  "reported_by" integer,
  "category" varchar,
  "description" text,
  "priority" varchar DEFAULT 'NORMAL',
  "status" varchar DEFAULT 'REPORTED',
  "assigned_to" integer,
  "resolution_date" timestamp,
  "resolution_notes" text,
  "created_at" timestamp,
  "updated_at" timestamp
);

CREATE TABLE "invoices" (
  "invoice_id" integer PRIMARY KEY,
  "invoice_number" varchar UNIQUE,
  "booking_id" integer UNIQUE,
  "guest_id" integer,
  "check_in_date" date,
  "check_out_date" date,
  "number_of_nights" integer,
  "room_charge" decimal,
  "extra_charges" decimal DEFAULT 0,
  "service_charges" decimal DEFAULT 0,
  "tax_amount" decimal DEFAULT 0,
  "total_amount" decimal,
  "paid_amount" decimal DEFAULT 0,
  "balance_amount" decimal,
  "payment_status" varchar DEFAULT 'PENDING',
  "invoice_date" timestamp DEFAULT (CURRENT_TIMESTAMP),
  "due_date" date,
  "created_at" timestamp,
  "updated_at" timestamp
);

CREATE TABLE "payments" (
  "payment_id" integer PRIMARY KEY,
  "invoice_id" integer,
  "booking_id" integer,
  "guest_id" integer,
  "amount" decimal,
  "payment_method" varchar,
  "payment_status" varchar DEFAULT 'PENDING',
  "transaction_id" varchar UNIQUE,
  "payment_date" timestamp DEFAULT (CURRENT_TIMESTAMP),
  "refund_amount" decimal DEFAULT 0,
  "refund_date" timestamp,
  "refund_reason" varchar,
  "received_by" integer,
  "notes" text,
  "created_at" timestamp,
  "updated_at" timestamp
);

CREATE TABLE "room_services" (
  "service_id" integer PRIMARY KEY,
  "booking_id" integer,
  "room_id" integer,
  "service_type" varchar,
  "description" text,
  "quantity" integer DEFAULT 1,
  "unit_price" decimal,
  "total_price" decimal,
  "service_date" timestamp DEFAULT (CURRENT_TIMESTAMP),
  "status" varchar DEFAULT 'REQUESTED',
  "created_at" timestamp,
  "updated_at" timestamp
);

COMMENT ON COLUMN "users"."username" IS 'Indexed';

COMMENT ON COLUMN "users"."email" IS 'Indexed';

ALTER TABLE "users" ADD FOREIGN KEY ("role_id") REFERENCES "roles" ("role_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "users" ADD FOREIGN KEY ("user_id") REFERENCES "guests" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "rooms" ADD FOREIGN KEY ("room_type_id") REFERENCES "room_types" ("room_type_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "bookings" ADD FOREIGN KEY ("guest_id") REFERENCES "guests" ("guest_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "bookings" ADD FOREIGN KEY ("room_id") REFERENCES "rooms" ("room_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "bookings" ADD FOREIGN KEY ("created_by") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "booking_guests" ADD FOREIGN KEY ("booking_id") REFERENCES "bookings" ("booking_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "housekeeping_tasks" ADD FOREIGN KEY ("room_id") REFERENCES "rooms" ("room_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "housekeeping_tasks" ADD FOREIGN KEY ("assigned_to") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "housekeeping_tasks" ADD FOREIGN KEY ("created_by") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "maintenance_issues" ADD FOREIGN KEY ("room_id") REFERENCES "rooms" ("room_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "maintenance_issues" ADD FOREIGN KEY ("reported_by") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "maintenance_issues" ADD FOREIGN KEY ("assigned_to") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "bookings" ADD FOREIGN KEY ("booking_id") REFERENCES "invoices" ("booking_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "invoices" ADD FOREIGN KEY ("guest_id") REFERENCES "guests" ("guest_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payments" ADD FOREIGN KEY ("invoice_id") REFERENCES "invoices" ("invoice_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payments" ADD FOREIGN KEY ("booking_id") REFERENCES "bookings" ("booking_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payments" ADD FOREIGN KEY ("guest_id") REFERENCES "guests" ("guest_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payments" ADD FOREIGN KEY ("received_by") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "room_services" ADD FOREIGN KEY ("booking_id") REFERENCES "bookings" ("booking_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "room_services" ADD FOREIGN KEY ("room_id") REFERENCES "rooms" ("room_id") DEFERRABLE INITIALLY IMMEDIATE;

-- Defer constraint checking for INSERT
BEGIN;
SET CONSTRAINTS ALL DEFERRED;

INSERT INTO "roles" ("role_id", "role_name", "description")
VALUES
  (1, 'ADMIN', 'System administrator with total management rights'),
  (2, 'RECEPTIONIST', 'Front desk operator managing desk entries'),
  (3, 'HOUSEKEEPING', 'Staff managing room state logs'),
  (4, 'GUEST', 'Customer web portal user interface account');
INSERT INTO "users" ("user_id", "username", "email", "password_hash", "phone", "first_name", "last_name", "role_id", "status")
VALUES
  (1, 'clark_admin', 'clark@hotel.com', 'hashed_pass_01', '+100112233', 'Clark', 'Kent', 1, 'ACTIVE'),
  (2, 'bruce_guest', 'bruce@wayne.com', 'hashed_pass_02', '+199887766', 'Bruce', 'Wayne', 4, 'ACTIVE');
INSERT INTO "guests" ("guest_id", "guest_code", "user_id", "first_name", "last_name", "email", "phone", "status", "loyalty_tier")
VALUES
  (501, 'GST-100201', 2, 'Bruce', 'Wayne', 'bruce@wayne.com', '+199887766', 'ACTIVE', 'PLATINUM'),
  (502, 'GST-100202', NULL, 'Diana', 'Prince', 'diana@themyscira.com', '+155443322', 'ACTIVE', 'BRONZE');
INSERT INTO "room_types" ("room_type_id", "type_name", "description", "capacity", "base_price", "status")
VALUES
  (10, 'Standard', 'Cozy room with essential amenities for up to two guests.', 2, 85, 'ACTIVE'),
  (11, 'Deluxe', 'Spacious executive layout featuring premium amenities and scenic view.', 3, 150, 'ACTIVE');
INSERT INTO "rooms" ("room_id", "room_number", "room_type_id", "floor", "status")
VALUES
  (101, 'ROOM-101', 10, '1st Floor', 'OCCUPIED'),
  (102, 'ROOM-102', 11, '1st Floor', 'AVAILABLE');
INSERT INTO "bookings" ("booking_id", "booking_number", "guest_id", "room_id", "check_in_date", "check_out_date", "base_price", "final_amount", "booking_status", "created_by")
VALUES
  (8001, 'BK-202607-0001', 501, 101, '2026-07-08', '2026-07-12', 85, 340, 'CHECKED_IN', 1);
INSERT INTO "booking_guests" ("booking_guest_id", "booking_id", "first_name", "last_name", "age")
VALUES
  (901, 8001, 'Alfred', 'Pennyworth', 65);
INSERT INTO "housekeeping_tasks" ("task_id", "room_id", "assigned_to", "task_type", "priority", "status", "scheduled_date", "created_by")
VALUES
  (7001, 102, 3, 'CLEANING', 'NORMAL', 'PENDING', '2026-07-08', 1);
INSERT INTO "maintenance_issues" ("issue_id", "room_id", "reported_by", "category", "description", "status")
VALUES
  (601, 101, 3, 'Plumbing', 'Leaky shower head faucet in the bathroom.', 'REPORTED');
INSERT INTO "invoices" ("invoice_id", "invoice_number", "booking_id", "guest_id", "number_of_nights", "room_charge", "total_amount", "balance_amount")
VALUES
  (401, 'INV-2026-0089', 8001, 501, 4, 340, 340, 340);
INSERT INTO "room_services" ("service_id", "booking_id", "room_id", "service_type", "quantity", "unit_price", "total_price", "status")
VALUES
  (301, 8001, 101, 'Dining', 2, 15, 30, 'COMPLETED');
INSERT INTO "payments" ("payment_id", "invoice_id", "booking_id", "guest_id", "amount", "payment_method", "payment_status", "transaction_id", "received_by")
VALUES
  (9001, 401, 8001, 501, 340, 'CREDIT_CARD', 'COMPLETED', 'TXN-HOTEL-776622', 1);

SET CONSTRAINTS ALL IMMEDIATE;
COMMIT;