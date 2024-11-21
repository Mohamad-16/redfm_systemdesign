-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-11-21T07:36:49.094Z

CREATE TABLE "engagement" (
  "id" BIGSERIAL PRIMARY KEY,
  "engagement_type" varchar(100),
  "engagement_title" varchar(1000),
  "engagement_desc" text,
  "engagement_content" text,
  "engagement_image_url" text,
  "engagement_video_url" text,
  "engagement_url" text,
  "engagement_current_like_count" int,
  "engagement_current_comment_count" int,
  "engagement_current_share_count" int,
  "country_details" JSON,
  "state_details" JSON,
  "city_details" JSON,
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

CREATE TABLE "engagement_like" (
  "id" BIGSERIAL PRIMARY KEY,
  "engagement_id" bigint,
  "user_id" bigint,
  "user_name" varchar(500),
  "like_date" datetime DEFAULT (GETDATE())
);

CREATE TABLE "engagement_comment" (
  "id" BIGSERIAL PRIMARY KEY,
  "engagement_id" bigint,
  "user_id" bigint,
  "user_name" varchar(500),
  "parent_comment_id" bigint,
  "comment_text" text NOT NULL,
  "comment_date" datetime DEFAULT (GETDATE()),
  "is_active" bit NOT NULL DEFAULT 1,
  "is_deleted" bit NOT NULL DEFAULT 0,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" datetime
);

CREATE TABLE "engagement_share" (
  "id" BIGSERIAL PRIMARY KEY,
  "engagement_id" bigint,
  "user_id" bigint,
  "user_name" varchar(500),
  "share_date" datetime DEFAULT (GETDATE()),
  "shared_to" varchar(500)
);

ALTER TABLE "engagement_like" ADD FOREIGN KEY ("engagement_id") REFERENCES "engagement" ("id");

ALTER TABLE "engagement_comment" ADD FOREIGN KEY ("engagement_id") REFERENCES "engagement" ("id");

ALTER TABLE "engagement_share" ADD FOREIGN KEY ("engagement_id") REFERENCES "engagement" ("id");
