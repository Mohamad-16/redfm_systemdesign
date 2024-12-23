-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-23T05:40:25.087Z

CREATE SCHEMA "customer";

CREATE TABLE "customer"."subscriber" (
  "id" BIGSERIAL PRIMARY KEY,
  "name" varchar(500) NOT NULL,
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
  "subscription_details" JSONB,
  "geo_coordinates" JSONB,
  "country_details" JSONB,
  "state_details" JSONB,
  "city_details" JSONB,
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now()),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz,
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" timestamptz
);

CREATE TABLE "customer"."customer_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (now()),
  "changes" JSONB
);

CREATE TABLE "customer"."request_submissions" (
  "id" BIGSERIAL PRIMARY KEY,
  "request_type" varchar(50) NOT NULL,
  "name" varchar(500) NOT NULL,
  "email" varchar(500),
  "contact_number" varchar(50) NOT NULL,
  "city" varchar(100),
  "state" varchar(100),
  "pin_code" varchar(20),
  "station_detail" JSONB,
  "rj_detail" JSONB,
  "reason" text,
  "job_category" varchar(100),
  "work_experience" varchar(100),
  "brief_profile" text,
  "media_file_name" varchar(500),
  "media_file_size" integer,
  "created_at" timestamptz DEFAULT (now()),
  "status" varchar(20) NOT NULL DEFAULT 'Pending',
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "updated_by" bigint,
  "updated_at" timestamptz,
  "deleted_by" bigint,
  "deleted_at" timestamptz
);

COMMENT ON COLUMN "customer"."request_submissions"."request_type" IS 'enum: lets_collab, studio_visit, careers, contact_us';

COMMENT ON COLUMN "customer"."request_submissions"."status" IS 'enum: Pending, In Progress, Completed';
