-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2025-07-01T14:12:07.857Z

CREATE SCHEMA "content";

CREATE TABLE "content"."redline" (
  "id" BIGSERIAL PRIMARY KEY,
  "thumbnail_url" text,
  "title" varchar(1000) NOT NULL,
  "description" text,
  "content_body" text,
  "category" varchar(1000),
  "station_details" JSONB,
  "published_at" timestamptz,
  "redirect_url" text,
  "meta_title" text,
  "meta_description" text,
  "meta_keywords" text,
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
  "video_url" text,
  "station_details" JSONB,
  "group_tag_details" JSONB,
  "language_details" JSONB,
  "published_at" timestamptz,
  "status" varchar(20) DEFAULT 'Draft',
  "is_active" boolean DEFAULT false,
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

CREATE TABLE "content"."instagram_post" (
  "id" bigserial PRIMARY KEY,
  "title" varchar(1000) NOT NULL,
  "post_url" varchar NOT NULL,
  "station_details" jsonb,
  "weight" int NOT NULL DEFAULT 0,
  "created_at" timestamp NOT NULL DEFAULT (now()),
  "updated_at" timestamp NOT NULL DEFAULT (now()),
  "is_live" boolean NOT NULL DEFAULT false,
  "is_deleted" boolean NOT NULL DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "deleted_by" bigint,
  "deleted_by_name" varchar(500)
);

COMMENT ON COLUMN "content"."redline"."status" IS 'For specifying "Draft", "Active"';

COMMENT ON COLUMN "content"."web_story"."status" IS 'For specifying "Draft", "Active"';
