-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-23T12:32:53.205Z

CREATE SCHEMA "poll";

CREATE TABLE "poll"."poll" (
  "id" BIGSERIAL PRIMARY KEY,
  "title" varchar(1000) NOT NULL,
  "description" text,
  "question_text" varchar(1000) NOT NULL,
  "thumbnail_image_url" text,
  "poll_start_date" timestamptz NOT NULL DEFAULT (now()),
  "poll_end_date" timestamptz NOT NULL,
  "station_details" JSONB,
  "language_details" JSONB,
  "options" JSONB,
  "topic_type_details" JSONB,
  "topic_url" text,
  "status" varchar(20) DEFAULT 'Draft',
  "is_live" boolean DEFAULT false,
  "is_deleted" boolean DEFAULT false,
  "created_by" varchar(100),
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now()),
  "updated_by" varchar(100),
  "updated_by_name" varchar(500),
  "updated_at" timestamptz,
  "deleted_by" varchar(100),
  "deleted_by_name" varchar(500),
  "deleted_at" timestamptz
);

CREATE TABLE "poll"."poll_response" (
  "id" BIGSERIAL PRIMARY KEY,
  "poll_id" bigint,
  "selected_option_id" int NOT NULL,
  "user_id" varchar(100),
  "user_name" varchar(500),
  "response_date" timestamptz NOT NULL DEFAULT (now()),
  "created_at" timestamptz DEFAULT (now())
);

CREATE TABLE "poll"."topic_type" (
  "id" BIGSERIAL PRIMARY KEY,
  "topic_type_name" varchar(100) NOT NULL,
  "description" text,
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" varchar(100),
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now()),
  "updated_by" varchar(100),
  "updated_by_name" varchar(500),
  "updated_at" timestamptz,
  "deleted_by" varchar(100),
  "deleted_by_name" varchar(500),
  "deleted_at" timestamptz
);

CREATE INDEX ON "poll"."poll" ("poll_start_date", "poll_end_date");

CREATE INDEX ON "poll"."poll" ("is_live");

CREATE INDEX ON "poll"."poll" ("station_details", "language_details");

CREATE INDEX ON "poll"."poll_response" ("poll_id", "user_id");

CREATE INDEX ON "poll"."poll_response" ("user_id", "response_date");

COMMENT ON COLUMN "poll"."poll"."status" IS 'For specifying "Draft", "Active"';

ALTER TABLE "poll"."poll_response" ADD FOREIGN KEY ("poll_id") REFERENCES "poll"."poll" ("id");
