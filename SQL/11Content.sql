-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-21T09:50:54.159Z

CREATE SCHEMA "content";

CREATE TABLE "content"."redline" (
  "id" BIGSERIAL PRIMARY KEY,
  "thumbnail_url" text,
  "title" varchar(1000) NOT NULL,
  "description" text,
  "category" varchar(1000),
  "station_details" JSON,
  "published_at" timestamptz,
  "redirect_url" text,
  "status" varchar(20) DEFAULT 'Draft',
  "is_featured" boolean DEFAULT false,
  "is_live" boolean DEFAULT false,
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

CREATE TABLE "content"."web_story" (
  "id" BIGSERIAL PRIMARY KEY,
  "title" varchar(1000) NOT NULL,
  "content_body" text,
  "media_url" text,
  "author_name" varchar(250),
  "published_at" datetime,
  "web_story_tags" JSON,
  "country_details" JSON,
  "state_details" JSON,
  "city_details" JSON,
  "seo_keywords_details" JSON,
  "is_featured" boolean DEFAULT false,
  "is_active" boolean DEFAULT false,
  "is_deleted" boolean DEFAULT false,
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
