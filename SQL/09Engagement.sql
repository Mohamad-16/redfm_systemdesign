-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-13T06:15:20.075Z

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
  "is_active" boolean DEFAULT false,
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

CREATE TABLE "engagement_like" (
  "id" BIGSERIAL PRIMARY KEY,
  "engagement_id" bigint,
  "user_id" bigint,
  "user_name" varchar(500),
  "like_date" timestamptz DEFAULT (CURRENT_TIMESTAMP)
);

CREATE TABLE "engagement_comment" (
  "id" BIGSERIAL PRIMARY KEY,
  "engagement_id" bigint,
  "user_id" bigint,
  "user_name" varchar(500),
  "parent_comment_id" bigint,
  "comment_text" text NOT NULL,
  "comment_date" timestamptz DEFAULT (CURRENT_TIMESTAMP),
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" timestamptz
);

CREATE TABLE "engagement_share" (
  "id" BIGSERIAL PRIMARY KEY,
  "engagement_id" bigint,
  "user_id" bigint,
  "user_name" varchar(500),
  "share_date" timestamptz DEFAULT (CURRENT_TIMESTAMP),
  "shared_to" varchar(500)
);

ALTER TABLE "engagement_like" ADD FOREIGN KEY ("engagement_id") REFERENCES "engagement" ("id");

ALTER TABLE "engagement_comment" ADD FOREIGN KEY ("engagement_id") REFERENCES "engagement" ("id");

ALTER TABLE "engagement_share" ADD FOREIGN KEY ("engagement_id") REFERENCES "engagement" ("id");
