-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-11-21T07:36:35.527Z

CREATE TABLE "show" (
  "id" BIGSERIAL PRIMARY KEY,
  "show_name" varchar(1000) NOT NULL,
  "show_desc" text,
  "show_timings" JSONB,
  "show_date" datetime,
  "show_start_time" datetime,
  "show_end_time" datetime,
  "show_url" text,
  "show_thumbnail_image_url" text,
  "banner_details" JSON,
  "gallery_image" JSON,
  "artist_profile_details" JSON,
  "show_type_details" JSON,
  "city_details" JSON,
  "seo_keywords_details" JSON,
  "is_station_wise" bit NOT NULL DEFAULT 0,
  "is_live" bit NOT NULL DEFAULT 0,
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

CREATE TABLE "show_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" datetime DEFAULT (GETDATE()),
  "changes" JSONB
);

CREATE TABLE "show_type" (
  "id" BIGSERIAL PRIMARY KEY,
  "show_type_name" varchar(1000) NOT NULL,
  "show_type_desc" text,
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

CREATE TABLE "seo_keywords" (
  "id" BIGSERIAL PRIMARY KEY,
  "keyword" varchar(1000) UNIQUE NOT NULL,
  "is_active" bit NOT NULL DEFAULT 1,
  "is_deleted" bit NOT NULL DEFAULT 0,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE())
);

CREATE TABLE "show_station_map" (
  "id" BIGSERIAL PRIMARY KEY,
  "show_id" bigint,
  "station_id" bigint,
  "show_url" text,
  "show_thumbnail_image_url" text,
  "seo_keywords_details" JSON,
  "description" text,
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

ALTER TABLE "show_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "show" ("id");

ALTER TABLE "show_station_map" ADD FOREIGN KEY ("show_id") REFERENCES "show" ("id");
