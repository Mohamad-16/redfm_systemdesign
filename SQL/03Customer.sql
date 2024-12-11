-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-11T06:41:32.973Z

CREATE TABLE "customer" (
  "id" BIGSERIAL PRIMARY KEY,
  "customer_name" varchar(500) NOT NULL,
  "contact_number" varchar(500),
  "email" varchar(500) UNIQUE NOT NULL,
  "password_hash" varchar(500),
  "sso_provider" varchar(100),
  "sso_user_id" varchar(500),
  "last_login_device" text,
  "last_login_at" timestamptz,
  "last_login_ip" varchar(100),
  "password_reset_url" text,
  "password_reset_token" varchar(1000),
  "password_reset_expiration" timestamptz,
  "profile_picture_url" text,
  "is_contact_number_verified" boolean DEFAULT false,
  "contact_verification_otp" varchar(20),
  "contact_verified_at" timestamptz,
  "is_email_verified" boolean DEFAULT false,
  "email_verification_url" text,
  "email_verified_at" timestamptz,
  "is_subscription_active" boolean DEFAULT false,
  "subscription_expiry_date" timestamptz,
  "subscription_details" JSON,
  "geo_coordinates" JSON,
  "country_details" JSON,
  "state_details" JSON,
  "city_details" JSON,
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (CURRENT_TIMESTAMP),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz,
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" timestamptz
);

CREATE TABLE "customer_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (CURRENT_TIMESTAMP),
  "changes" JSONB
);

CREATE TABLE "refresh_token" (
  "id" BIGSERIAL PRIMARY KEY,
  "customer_id" bigint,
  "token" varchar(1000) NOT NULL,
  "expires_at" timestamptz NOT NULL,
  "created_at" timestamptz DEFAULT (CURRENT_TIMESTAMP),
  "revoked_on" timestamptz,
  "is_revoked" boolean DEFAULT false
);

CREATE TABLE "subscription" (
  "id" BIGSERIAL PRIMARY KEY,
  "subscription_type" varchar(100),
  "user_details" JSON,
  "user_subscription_details" JSON,
  "reminder_date_and_time" timestamptz,
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_at" timestamptz DEFAULT (CURRENT_TIMESTAMP),
  "deleted_at" timestamptz
);

CREATE TABLE "feedback_form" (
  "id" BIGSERIAL PRIMARY KEY,
  "feedback_type" varchar(1000),
  "feedback_title" varchar(1000),
  "feedback_desc" text,
  "feedback_content" text,
  "feedback_content_url" text,
  "feedback_form_content_structure" JSON,
  "feedback_image_url" text,
  "feedback_video_url" text,
  "feedback_url" text,
  "is_active" boolean DEFAULT false,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (CURRENT_TIMESTAMP),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz,
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" timestamptz
);

CREATE TABLE "feedback_response" (
  "id" BIGSERIAL PRIMARY KEY,
  "feedback_id" bigint,
  "user_details" JSON,
  "feedback_form_response" JSON,
  "created_at" timestamptz DEFAULT (CURRENT_TIMESTAMP)
);

CREATE TABLE "customer_request" (
  "id" BIGSERIAL PRIMARY KEY,
  "customer_request_type" varchar(100),
  "user_details" JSON,
  "created_at" timestamptz DEFAULT (CURRENT_TIMESTAMP),
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" timestamptz
);

CREATE TABLE "favourite" (
  "id" BIGSERIAL PRIMARY KEY,
  "user_id" bigint,
  "user_name" varchar(500),
  "content_type" varchar(100),
  "content_id" JSON,
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_at" timestamptz DEFAULT (CURRENT_TIMESTAMP),
  "deleted_at" timestamptz
);

CREATE TABLE "watch_history" (
  "id" BIGSERIAL PRIMARY KEY,
  "ip_address" varchar(50),
  "geo_coordinates" JSON,
  "content_type" varchar(100),
  "content_id" JSON,
  "watch_time" int,
  "created_at" timestamptz DEFAULT (CURRENT_TIMESTAMP),
  "country_details" JSON,
  "state_details" JSON,
  "city_details" JSON
);

ALTER TABLE "feedback_response" ADD FOREIGN KEY ("feedback_id") REFERENCES "feedback_form" ("id");
