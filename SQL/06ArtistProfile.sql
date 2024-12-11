-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-11T06:41:38.427Z

CREATE TABLE "artist_profile" (
  "id" BIGSERIAL PRIMARY KEY,
  "artist_profile_image_url" text,
  "artist_profile_thumbnail_image_url" text,
  "artist_type_details" JSON,
  "name" varchar(500) NOT NULL,
  "station_details" JSON,
  "language_details" JSON,
  "show_details" JSON,
  "contact_number" varchar(20),
  "email_address" varchar(500),
  "bio" text,
  "social_media_link" JSON,
  "interests" JSON,
  "gallery" JSON,
  "videos" JSON,
  "status" varchar(20) DEFAULT 'Draft',
  "is_live" boolean DEFAULT false,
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

CREATE TABLE "artist_profile_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (CURRENT_TIMESTAMP),
  "changes" JSONB
);

CREATE TABLE "artist_type" (
  "id" BIGSERIAL PRIMARY KEY,
  "artist_type_name" varchar(500) NOT NULL,
  "artist_type_desc" text,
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

CREATE TABLE "interests" (
  "id" BIGSERIAL PRIMARY KEY,
  "keyword" varchar(1000) UNIQUE NOT NULL,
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

ALTER TABLE "artist_profile_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "artist_profile" ("id");
