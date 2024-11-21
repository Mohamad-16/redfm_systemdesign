-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-11-21T07:36:47.157Z

CREATE TABLE "poll" (
  "id" BIGSERIAL PRIMARY KEY,
  "topic_title" varchar(1000),
  "topic_type_details" JSON,
  "topic_desc" text,
  "topic_image_url" text,
  "topic_url" text,
  "topic_option_details" JSON,
  "topic_start_date" datetime NOT NULL,
  "topic_end_date" datetime NOT NULL,
  "quiz_answer" int,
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

CREATE TABLE "poll_response" (
  "id" BIGSERIAL PRIMARY KEY,
  "topic_id" bigint,
  "topic_option_id" bigint,
  "user_id" bigint,
  "user_name" varchar(500),
  "response_date" datetime NOT NULL DEFAULT (GETDATE())
);

CREATE TABLE "topic_type" (
  "id" BIGSERIAL PRIMARY KEY,
  "topic_type_name" varchar(1000),
  "topic_type_desc" text,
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

ALTER TABLE "poll_response" ADD FOREIGN KEY ("topic_id") REFERENCES "poll" ("id");
