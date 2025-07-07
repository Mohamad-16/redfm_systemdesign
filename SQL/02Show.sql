-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2025-07-01T14:11:22.368Z

CREATE SCHEMA "show";

CREATE TABLE "show"."show" (
  "id" BIGSERIAL PRIMARY KEY,
  "name" varchar(1000) NOT NULL,
  "description" text,
  "timings" JSONB,
  "thumbnail_image_url" text,
  "rj_details" JSONB,
  "station_details" JSONB,
  "language_details" JSONB,
  "genre_details" JSONB,
  "is_station_wise" boolean DEFAULT false,
  "station_wise_details" JSONB,
  "status" varchar(20) DEFAULT 'Draft',
  "is_live" boolean DEFAULT false,
  "meta_keywords" text,
  "meta_description" text,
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

CREATE TABLE "show"."show_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (now()),
  "changes" JSONB
);

CREATE TABLE "show"."live_chat" (
  "id" BIGSERIAL PRIMARY KEY,
  "title" varchar(1000) NOT NULL,
  "description" text,
  "show_id" bigint,
  "meeting_link" text NOT NULL,
  "start_time" timestamptz NOT NULL,
  "end_time" timestamptz NOT NULL,
  "status" varchar(20) DEFAULT 'Draft',
  "is_live" boolean DEFAULT false,
  "station_details" JSONB,
  "rj_details" JSONB,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now()),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz,
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" timestamptz,
  "is_deleted" boolean DEFAULT false
);

CREATE TABLE "show"."live_chat_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (now()),
  "changes" JSONB
);

COMMENT ON COLUMN "show"."show"."station_wise_details" IS 'Object of {  stationId: { title, description } }';

COMMENT ON COLUMN "show"."show"."status" IS 'For specifying "Draft", "Active"';

COMMENT ON COLUMN "show"."live_chat"."show_id" IS 'Optional reference to associated show';

COMMENT ON COLUMN "show"."live_chat"."status" IS 'For specifying "Draft", "Live", "Cancelled"';

ALTER TABLE "show"."show_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "show"."show" ("id");

ALTER TABLE "show"."live_chat" ADD FOREIGN KEY ("show_id") REFERENCES "show"."show" ("id");

ALTER TABLE "show"."live_chat_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "show"."live_chat" ("id");
