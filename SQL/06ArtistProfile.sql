-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-11-21T07:36:43.387Z

CREATE TABLE "artist_profile" (
  "id" BIGSERIAL PRIMARY KEY,
  "artist_profile_image_url" text,
  "artist_profile_thumbnail_image_url" text,
  "artist_type_details" JSON,
  "name" varchar(500) NOT NULL,
  "country_details" JSON,
  "state_details" JSON,
  "city_details" JSON,
  "show_details" JSON,
  "contact_number" varchar(20),
  "email_address" varchar(500),
  "bio" text,
  "social_media_link" JSON,
  "gallery_image" JSON,
  "is_draft" bit NOT NULL DEFAULT 0,
  "is_active" bit NOT NULL DEFAULT 0,
  "is_deleted" bit NOT NULL DEFAULT 0,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE()),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" datetime,
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" datetime
);

CREATE TABLE "artist_profile_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" datetime DEFAULT (GETDATE()),
  "changes" JSONB
);

CREATE TABLE "artist_type" (
  "id" BIGSERIAL PRIMARY KEY,
  "artist_type_name" varchar(500) NOT NULL,
  "artist_type_desc" text,
  "is_active" bit NOT NULL DEFAULT 1,
  "is_deleted" bit NOT NULL DEFAULT 0,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE()),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" datetime,
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" datetime
);

ALTER TABLE "artist_profile_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "artist_profile" ("id");
