-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2025-01-04T15:47:56.562Z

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

CREATE TABLE "poll"."poll_response" (
  "id" BIGSERIAL PRIMARY KEY,
  "poll_id" bigint,
  "option_id" bigint NOT NULL,
  "user_id" bigint,
  "user_name" varchar(500),
  "created_at" timestamptz DEFAULT (now())
);

CREATE INDEX ON "poll"."poll" ("poll_start_date", "poll_end_date");

CREATE INDEX ON "poll"."poll" ("is_live");

CREATE INDEX ON "poll"."poll" ("station_details", "language_details");

CREATE INDEX ON "poll"."poll_response" ("poll_id", "user_id");

CREATE INDEX ON "poll"."poll_response" ("user_id", "created_at");

COMMENT ON COLUMN "poll"."poll"."status" IS 'For specifying "Draft", "Active"';

ALTER TABLE "poll"."poll_response" ADD FOREIGN KEY ("poll_id") REFERENCES "poll"."poll" ("id");
