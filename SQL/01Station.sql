-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-11-21T07:36:33.657Z

CREATE TABLE "station" (
  "id" BIGSERIAL PRIMARY KEY,
  "station_name" varchar(500),
  "station_logo_url" text,
  "station_logo_footer_url" text,
  "station_thumbnail_logo_url" text,
  "station_address" varchar(2000),
  "station_contact_number_details" JSON,
  "geo_coordinates" JSON,
  "artist_profile_details" JSON,
  "show_details" JSON,
  "country_details" JSON,
  "state_details" JSON,
  "city_details" JSON,
  "station_address_landmark" varchar(1000),
  "station_pin" varchar(20),
  "social_media_link" JSON,
  "seo_keywords_details" JSON,
  "is_active" bit NOT NULL DEFAULT 0,
  "is_deleted" bit NOT NULL DEFAULT 0,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE()),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" datetime DEFAULT (GETDATE()),
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" datetime
);

CREATE TABLE "station_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" datetime DEFAULT (GETDATE()),
  "changes" JSONB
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

CREATE TABLE "user_station_role_map" (
  "id" bigserial PRIMARY KEY,
  "user_id" bigint,
  "station_id" bigint,
  "role_id" bigint,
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

CREATE TABLE "role" (
  "id" BIGSERIAL PRIMARY KEY,
  "role_name" varchar(100) UNIQUE NOT NULL,
  "description" varchar(1000),
  "access" JSON,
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

CREATE TABLE "role_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" datetime DEFAULT (GETDATE()),
  "changes" JSONB
);

ALTER TABLE "station_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "station" ("id");

ALTER TABLE "user_station_role_map" ADD FOREIGN KEY ("station_id") REFERENCES "station" ("id");

ALTER TABLE "user_station_role_map" ADD FOREIGN KEY ("role_id") REFERENCES "role" ("id");

ALTER TABLE "role_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "role" ("id");
