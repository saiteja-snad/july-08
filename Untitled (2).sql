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
  "email_verified" boolean DEFAULT false,
  "phone_verified" boolean DEFAULT false,
  "status" varchar DEFAULT 'ACTIVE',
  "last_login" timestamp,
  "created_at" timestamp DEFAULT (CURRENT_TIMESTAMP),
  "updated_at" timestamp
);

CREATE TABLE "addresses" (
  "address_id" integer PRIMARY KEY,
  "user_id" integer,
  "address_line1" varchar,
  "address_line2" varchar,
  "city" varchar,
  "state" varchar,
  "zip_code" varchar,
  "country" varchar,
  "address_type" varchar,
  "is_default" boolean DEFAULT false,
  "created_at" timestamp
);

CREATE TABLE "categories" (
  "category_id" integer PRIMARY KEY,
  "category_name" varchar UNIQUE,
  "description" text,
  "parent_category_id" integer,
  "image_url" varchar,
  "status" varchar DEFAULT 'ACTIVE',
  "created_at" timestamp
);

CREATE TABLE "products" (
  "product_id" integer PRIMARY KEY,
  "product_name" varchar,
  "description" text,
  "category_id" integer,
  "seller_id" integer,
  "price" decimal,
  "discount_price" decimal,
  "cost_price" decimal,
  "stock_quantity" integer DEFAULT 0,
  "low_stock_threshold" integer DEFAULT 5,
  "sku" varchar UNIQUE,
  "weight" decimal,
  "dimensions" varchar,
  "status" varchar DEFAULT 'DRAFT',
  "views_count" integer DEFAULT 0,
  "average_rating" decimal DEFAULT 0,
  "total_reviews" integer DEFAULT 0,
  "created_at" timestamp,
  "updated_at" timestamp
);

CREATE TABLE "product_images" (
  "image_id" integer PRIMARY KEY,
  "product_id" integer,
  "image_url" varchar,
  "is_primary" boolean DEFAULT false,
  "image_order" integer DEFAULT 0,
  "alt_text" varchar,
  "created_at" timestamp
);

CREATE TABLE "product_attributes" (
  "attribute_id" integer PRIMARY KEY,
  "product_id" integer,
  "attribute_name" varchar,
  "attribute_value" varchar,
  "created_at" timestamp
);

CREATE TABLE "cart" (
  "cart_id" integer PRIMARY KEY,
  "user_id" integer UNIQUE,
  "coupon_code" varchar,
  "discount_amount" decimal DEFAULT 0,
  "total_amount" decimal DEFAULT 0,
  "created_at" timestamp,
  "updated_at" timestamp
);

CREATE TABLE "cart_items" (
  "cart_item_id" integer PRIMARY KEY,
  "cart_id" integer,
  "product_id" integer,
  "quantity" integer DEFAULT 1,
  "price_at_added" decimal,
  "created_at" timestamp,
  "updated_at" timestamp
);

CREATE TABLE "orders" (
  "order_id" integer PRIMARY KEY,
  "user_id" integer,
  "order_number" varchar UNIQUE,
  "order_date" timestamp DEFAULT (CURRENT_TIMESTAMP),
  "shipping_address_id" integer,
  "billing_address_id" integer,
  "sub_total" decimal,
  "tax_amount" decimal DEFAULT 0,
  "shipping_charge" decimal DEFAULT 0,
  "discount_amount" decimal DEFAULT 0,
  "total_amount" decimal,
  "payment_status" varchar DEFAULT 'PENDING',
  "order_status" varchar DEFAULT 'PENDING',
  "delivery_date" date,
  "shipped_date" timestamp,
  "delivered_date" timestamp,
  "tracking_number" varchar,
  "notes" text,
  "cancelled_at" timestamp,
  "cancellation_reason" varchar,
  "created_at" timestamp,
  "updated_at" timestamp
);

CREATE TABLE "order_items" (
  "order_item_id" integer PRIMARY KEY,
  "order_id" integer,
  "product_id" integer,
  "quantity" integer,
  "price_at_order" decimal,
  "total_price" decimal,
  "created_at" timestamp
);

CREATE TABLE "payments" (
  "payment_id" integer PRIMARY KEY,
  "order_id" integer UNIQUE,
  "user_id" integer,
  "payment_method" varchar,
  "amount" decimal,
  "transaction_id" varchar UNIQUE,
  "payment_status" varchar DEFAULT 'PENDING',
  "payment_date" timestamp DEFAULT (CURRENT_TIMESTAMP),
  "refund_amount" decimal DEFAULT 0,
  "refund_date" timestamp,
  "refund_reason" varchar,
  "gateway_response" text,
  "created_at" timestamp,
  "updated_at" timestamp
);

CREATE TABLE "reviews" (
  "review_id" integer PRIMARY KEY,
  "product_id" integer,
  "user_id" integer,
  "rating" integer,
  "title" varchar,
  "comment" text,
  "is_verified_purchase" boolean DEFAULT false,
  "status" varchar DEFAULT 'PENDING',
  "helpful_count" integer DEFAULT 0,
  "created_at" timestamp,
  "updated_at" timestamp
);

CREATE TABLE "coupons" (
  "coupon_id" integer PRIMARY KEY,
  "code" varchar UNIQUE,
  "description" text,
  "discount_type" varchar,
  "discount_value" decimal,
  "min_order_amount" decimal DEFAULT 0,
  "max_discount" decimal,
  "start_date" date,
  "end_date" date,
  "usage_limit" integer,
  "usage_count" integer DEFAULT 0,
  "user_limit" integer DEFAULT 1,
  "status" varchar DEFAULT 'ACTIVE',
  "created_at" timestamp
);

CREATE TABLE "user_coupons" (
  "user_coupon_id" integer PRIMARY KEY,
  "user_id" integer,
  "coupon_id" integer,
  "order_id" integer,
  "used_at" timestamp DEFAULT (CURRENT_TIMESTAMP),
  "status" varchar DEFAULT 'ACTIVE'
);

CREATE TABLE "wishlist" (
  "wishlist_id" integer PRIMARY KEY,
  "user_id" integer,
  "product_id" integer,
  "created_at" timestamp
);

COMMENT ON COLUMN "users"."username" IS 'Indexed';

COMMENT ON COLUMN "users"."email" IS 'Indexed';

COMMENT ON COLUMN "reviews"."rating" IS 'Check: 1-5';

ALTER TABLE "users" ADD FOREIGN KEY ("role_id") REFERENCES "roles" ("role_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "addresses" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "categories" ADD FOREIGN KEY ("parent_category_id") REFERENCES "categories" ("category_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "products" ADD FOREIGN KEY ("category_id") REFERENCES "categories" ("category_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "products" ADD FOREIGN KEY ("seller_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "product_images" ADD FOREIGN KEY ("product_id") REFERENCES "products" ("product_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "product_attributes" ADD FOREIGN KEY ("product_id") REFERENCES "products" ("product_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "users" ADD FOREIGN KEY ("user_id") REFERENCES "cart" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "cart_items" ADD FOREIGN KEY ("cart_id") REFERENCES "cart" ("cart_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "cart_items" ADD FOREIGN KEY ("product_id") REFERENCES "products" ("product_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "orders" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "orders" ADD FOREIGN KEY ("shipping_address_id") REFERENCES "addresses" ("address_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "orders" ADD FOREIGN KEY ("billing_address_id") REFERENCES "addresses" ("address_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "order_items" ADD FOREIGN KEY ("order_id") REFERENCES "orders" ("order_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "order_items" ADD FOREIGN KEY ("product_id") REFERENCES "products" ("product_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "orders" ADD FOREIGN KEY ("order_id") REFERENCES "payments" ("order_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payments" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "reviews" ADD FOREIGN KEY ("product_id") REFERENCES "products" ("product_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "reviews" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "user_coupons" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "user_coupons" ADD FOREIGN KEY ("coupon_id") REFERENCES "coupons" ("coupon_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "user_coupons" ADD FOREIGN KEY ("order_id") REFERENCES "orders" ("order_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "wishlist" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("user_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "wishlist" ADD FOREIGN KEY ("product_id") REFERENCES "products" ("product_id") DEFERRABLE INITIALLY IMMEDIATE;

-- Defer constraint checking for INSERT
BEGIN;
SET CONSTRAINTS ALL DEFERRED;

INSERT INTO "roles" ("role_id", "role_name", "description")
VALUES
  (1, 'ADMIN', 'Full system control'),
  (2, 'SELLER', 'Merchant access to manage product listings'),
  (3, 'CUSTOMER', 'Standard consumer buyer account');
INSERT INTO "users" ("user_id", "username", "email", "password_hash", "phone", "first_name", "last_name", "role_id", "status")
VALUES
  (1, 'alex_seller', 'alex@marketplace.com', 'hashed_pass_1', '+1234567890', 'Alex', 'Mercer', 2, 'ACTIVE'),
  (2, 'johndoe', 'john@buyer.com', 'hashed_pass_2', '+1987654321', 'John', 'Doe', 3, 'ACTIVE');
INSERT INTO "addresses" ("address_id", "user_id", "address_line1", "city", "state", "zip_code", "country", "address_type", "is_default")
VALUES
  (101, 2, '123 Main Street', 'Hyderabad', 'Telangana', '500081', 'India', 'SHIPPING', TRUE),
  (102, 2, '456 Business Rd', 'Hyderabad', 'Telangana', '500081', 'India', 'BILLING', TRUE);
INSERT INTO "categories" ("category_id", "category_name", "description", "parent_category_id", "status")
VALUES
  (1, 'Electronics', 'Gadgets and electronic devices', NULL, 'ACTIVE'),
  (2, 'Laptops', 'Portable personal computers', 1, 'ACTIVE');
INSERT INTO "products" ("product_id", "product_name", "category_id", "seller_id", "price", "stock_quantity", "sku", "status")
VALUES
  (10, 'Ultrabook Pro 15', 2, 1, 1200, 25, 'SKU-LP-150X', 'ACTIVE'),
  (11, 'Wireless Gaming Mouse', 1, 1, 45, 150, 'SKU-MS-WRLS', 'ACTIVE');
INSERT INTO "product_images" ("image_id", "product_id", "image_url", "is_primary", "image_order", "alt_text")
VALUES
  (1001, 10, 'https://marketplace.com', TRUE, 0, 'Front view of Ultrabook Pro 15'),
  (1002, 10, 'https://marketplace.com', FALSE, 1, 'Side profile view');
INSERT INTO "product_attributes" ("attribute_id", "product_id", "attribute_name", "attribute_value")
VALUES
  (501, 10, 'RAM', '16GB DDR5'),
  (502, 10, 'Storage', '1TB NVMe SSD'),
  (503, 11, 'DPI', 'Up to 26000 DPI');
INSERT INTO "cart" ("cart_id", "user_id", "coupon_code", "discount_amount", "total_amount")
VALUES
  (201, 2, 'WELCOME10', 4.5, 40.5);
INSERT INTO "cart_items" ("cart_item_id", "cart_id", "product_id", "quantity", "price_at_added")
VALUES
  (301, 201, 11, 1, 45);
INSERT INTO "orders" ("order_id", "user_id", "order_number", "shipping_address_id", "billing_address_id", "sub_total", "total_amount", "order_status")
VALUES
  (5001, 2, 'ORD-20260708-99A', 101, 102, 45, 45, 'PROCESSING');
INSERT INTO "order_items" ("order_item_id", "order_id", "product_id", "quantity", "price_at_order", "total_price")
VALUES
  (6001, 5001, 11, 1, 45, 45);
INSERT INTO "payments" ("payment_id", "order_id", "user_id", "payment_method", "amount", "transaction_id", "payment_status")
VALUES
  (7001, 5001, 2, 'CREDIT_CARD', 45, 'TXN-9988776655', 'COMPLETED');
INSERT INTO "reviews" ("review_id", "product_id", "user_id", "rating", "title", "comment", "is_verified_purchase", "status")
VALUES
  (8001, 11, 2, 5, 'Excellent mouse!', 'Very smooth tracking and long battery life.', TRUE, 'APPROVED');
INSERT INTO "coupons" ("coupon_id", "code", "discount_type", "discount_value", "status")
VALUES
  (1, 'WELCOME10', 'PERCENTAGE', 10, 'ACTIVE');
INSERT INTO "user_coupons" ("user_coupon_id", "user_id", "coupon_id", "order_id", "status")
VALUES
  (9001, 2, 1, 5001, 'USED');
INSERT INTO "wishlist" ("wishlist_id", "user_id", "product_id")
VALUES
  (4001, 2, 10);

SET CONSTRAINTS ALL IMMEDIATE;
COMMIT;