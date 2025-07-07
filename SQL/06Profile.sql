-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2025-07-01T14:11:40.747Z

CREATE SCHEMA "profile";

CREATE TABLE "profile"."profile" (
  "id" BIGSERIAL PRIMARY KEY,
  "profile_image_url" text,
  "profile_thumbnail_image_url" text,
  "profile_type" varchar(20),
  "name" varchar(500) NOT NULL,
  "station_details" JSONB,
  "language_details" JSONB,
  "show_details" JSONB,
  "contact_number" varchar(20),
  "email_address" varchar(500),
  "bio" text,
  "social_media_link" JSONB,
  "interests" JSONB,
  "gallery" JSONB,
  "videos" JSONB,
  "status" varchar(20) DEFAULT 'Draft',
  "is_live" boolean DEFAULT false,
  "meta_title" text,
  "meta_description" text,
  "meta_keywords" text,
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

CREATE TABLE "profile"."profile_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (now()),
  "changes" JSONB
);

CREATE TABLE "profile"."interests" (
  "id" BIGSERIAL PRIMARY KEY,
  "keyword" varchar(1000) UNIQUE NOT NULL,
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

COMMENT ON COLUMN "profile"."profile"."status" IS 'For specifying "Draft", "Active"';

ALTER TABLE "profile"."profile_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "profile"."profile" ("id");
