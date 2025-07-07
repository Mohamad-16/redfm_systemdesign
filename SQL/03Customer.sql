-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2025-07-01T14:11:26.563Z

CREATE SCHEMA "customer";

CREATE TABLE "customer"."subscriber" (
  "id" BIGSERIAL PRIMARY KEY,
  "name" varchar(500) NOT NULL,
  "email" varchar(500) UNIQUE NOT NULL,
  "password_hash" varchar(500),
  "sso_provider" varchar(100),
  "sso_user_id" varchar(500),
  "sso_access_token" varchar,
  "sso_id_token" varchar,
  "sso_refresh_token" varchar,
  "last_login_device" text,
  "last_login_at" timestamptz,
  "last_login_ip" varchar(100),
  "password_reset_url" text,
  "password_reset_token" varchar(1000),
  "password_reset_expiration" timestamptz,
  "is_email_verified" boolean DEFAULT false,
  "email_verification_url" text,
  "email_verified_at" timestamptz,
  "geo_coordinates" JSONB,
  "station_detail" JSONB,
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_at" timestamptz DEFAULT (now()),
  "updated_at" timestamptz
);

CREATE TABLE "customer"."session" (
  "id" BIGSERIAL PRIMARY KEY,
  "subscriber_id" bigint,
  "refresh_token" varchar(500) NOT NULL,
  "expires_at" timestamptz NOT NULL,
  "created_at" timestamptz DEFAULT (now())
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
  "subscriber_id" bigint,
  "request_type" varchar(50) NOT NULL,
  "name" varchar(500) NOT NULL,
  "email" varchar(500),
  "date_of_birth" text,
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
  "file_url" text,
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

COMMENT ON COLUMN "customer"."subscriber"."sso_provider" IS 'SSO provider name (e.g., Google, Facebook,X(Twitter))';

COMMENT ON COLUMN "customer"."request_submissions"."request_type" IS 'enum: lets_collab, studio_visit, careers, contact_us';

COMMENT ON COLUMN "customer"."request_submissions"."status" IS 'enum: Pending, In Progress, Completed';

ALTER TABLE "customer"."session" ADD FOREIGN KEY ("subscriber_id") REFERENCES "customer"."subscriber" ("id");

ALTER TABLE "customer"."request_submissions" ADD FOREIGN KEY ("subscriber_id") REFERENCES "customer"."subscriber" ("id") ON DELETE SET NULL ON UPDATE NO ACTION;
