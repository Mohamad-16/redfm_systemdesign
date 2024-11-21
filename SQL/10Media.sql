-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-11-21T07:36:50.940Z

CREATE TABLE "media" (
  "id" BIGSERIAL PRIMARY KEY,
  "media_title" varchar(1000) NOT NULL,
  "media_url" text NOT NULL,
  "media_type" varchar(100),
  "media_subtype" varchar(100),
  "media_category" JSON,
  "media_genre" JSON,
  "media_subgenre" JSON,
  "artist_profile_details" JSON,
  "published_at" datetime,
  "thumbnail_url" text,
  "duration" int,
  "description" text,
  "production_company_details" JSON,
  "director_details" JSON,
  "producer_details" JSON,
  "writer_details" JSON,
  "cast_details" JSON,
  "country_details" JSON,
  "state_details" JSON,
  "city_details" JSON,
  "social_media_link" JSON,
  "seo_keywords_details" JSON,
  "is_featured" bit NOT NULL DEFAULT 0,
  "is_active" bit NOT NULL DEFAULT 0,
  "is_deleted" bit NOT NULL DEFAULT 0,
  "primary_region_id" bigint,
  "primary_region_name" varchar(250),
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE()),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" datetime,
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" datetime,
  "is_series" bit NOT NULL DEFAULT 0
);

CREATE TABLE "media_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" datetime,
  "changes" JSONB
);

CREATE TABLE "media_tag" (
  "id" BIGSERIAL PRIMARY KEY,
  "tag_name" varchar(1000),
  "tag_description" text,
  "tag_popularity" int,
  "is_active" bit NOT NULL DEFAULT 1,
  "is_deleted" bit NOT NULL DEFAULT 0,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE())
);

CREATE TABLE "media_category" (
  "id" BIGSERIAL PRIMARY KEY,
  "category_name" varchar(1000) UNIQUE NOT NULL,
  "category_description" text,
  "is_active" bit NOT NULL DEFAULT 1,
  "is_deleted" bit NOT NULL DEFAULT 0,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE())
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

CREATE TABLE "episodes" (
  "id" BIGSERIAL PRIMARY KEY,
  "media_id" bigint,
  "episode_title" varchar(1000) NOT NULL,
  "episode_number" int NOT NULL,
  "duration" int,
  "published_at" datetime,
  "description" text,
  "thumbnail_url" text,
  "episode_media_url" text,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE())
);

CREATE TABLE "episodes_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" datetime DEFAULT (GETDATE()),
  "changes" JSONB
);

ALTER TABLE "media_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "media" ("id");

ALTER TABLE "episodes" ADD FOREIGN KEY ("media_id") REFERENCES "media" ("id");

ALTER TABLE "episodes_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "episodes" ("id");
