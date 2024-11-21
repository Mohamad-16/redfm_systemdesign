-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-11-21T07:36:54.660Z

CREATE TABLE "competition" (
  "id" BIGSERIAL PRIMARY KEY,
  "competition_name" varchar(1000) NOT NULL,
  "description" text,
  "competition_rules" text,
  "competition_image_url" text,
  "competition_video_url" text,
  "competition_url" text,
  "competition_address_details" JSON,
  "start_date" datetime NOT NULL,
  "end_date" datetime NOT NULL,
  "seo_keywords_details" JSON,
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

CREATE TABLE "participant" (
  "id" BIGSERIAL PRIMARY KEY,
  "competition_id" bigint,
  "participant_details" JSON,
  "country_details" JSON,
  "state_details" JSON,
  "city_details" JSON,
  "competition_category_details" JSON,
  "submission_url" text,
  "submission_comment" text,
  "is_active" bit NOT NULL DEFAULT 0,
  "is_deleted" bit NOT NULL DEFAULT 0,
  "created_at" datetime DEFAULT (GETDATE())
);

CREATE TABLE "competition_result" (
  "id" BIGSERIAL PRIMARY KEY,
  "competition_id" bigint,
  "participant_details" JSON,
  "position" int,
  "result_date" datetime DEFAULT (GETDATE()),
  "created_at" datetime DEFAULT (GETDATE()),
  "country_details" JSON,
  "state_details" JSON,
  "city_details" JSON
);

CREATE TABLE "competition_address" (
  "id" BIGSERIAL PRIMARY KEY,
  "address_name" varchar(1000),
  "address_line_1" varchar(1000),
  "address_line_2" varchar(1000),
  "address_landmark" varchar(1000),
  "country_details" JSON,
  "state_details" JSON,
  "city_details" JSON,
  "is_active" bit NOT NULL DEFAULT 1,
  "is_deleted" bit NOT NULL DEFAULT 0,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE()),
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" datetime
);

CREATE TABLE "competition_category" (
  "id" BIGSERIAL PRIMARY KEY,
  "competition_category_name" varchar(100) UNIQUE NOT NULL,
  "description" varchar(1000),
  "is_active" bit NOT NULL DEFAULT 1,
  "is_deleted" bit NOT NULL DEFAULT 0,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE()),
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

ALTER TABLE "participant" ADD FOREIGN KEY ("competition_id") REFERENCES "competition" ("id");

ALTER TABLE "competition_result" ADD FOREIGN KEY ("competition_id") REFERENCES "competition" ("id");
