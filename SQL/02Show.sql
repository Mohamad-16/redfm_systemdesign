-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-23T12:32:41.796Z

CREATE SCHEMA "show";

CREATE TABLE "show"."show" (
  "id" BIGSERIAL PRIMARY KEY,
  "name" varchar(1000) NOT NULL,
  "description" text,
  "timings" JSONB,
  "thumbnail_image_details" JSONB,
  "rj_details" JSONB,
  "station_details" JSONB,
  "is_station_wise" boolean DEFAULT false,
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

CREATE TABLE "show"."show_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (now()),
  "changes" JSONB
);

CREATE TABLE "show"."show_station_map" (
  "id" BIGSERIAL PRIMARY KEY,
  "show_id" bigint,
  "station_id" bigint,
  "show_thumbnail_image_url" text,
  "description" text,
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

CREATE TABLE "show"."live_chat" (
  "id" BIGSERIAL PRIMARY KEY,
  "title" varchar(1000) NOT NULL,
  "description" text,
  "show_id" bigint,
  "zoom_meeting_link" text NOT NULL,
  "start_time" timestamptz NOT NULL,
  "end_time" timestamptz NOT NULL,
  "status" varchar(20) DEFAULT 'Draft',
  "is_active" boolean DEFAULT true,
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
  "deleted_at" timestamptz
);

CREATE TABLE "show"."live_chat_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (now()),
  "changes" JSONB
);

COMMENT ON COLUMN "show"."show"."status" IS 'For specifying "Draft", "Active"';

COMMENT ON COLUMN "show"."live_chat"."show_id" IS 'Optional reference to associated show';

COMMENT ON COLUMN "show"."live_chat"."status" IS 'For specifying "Draft", "Live", "Cancelled"';

ALTER TABLE "show"."show_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "show"."show" ("id");

ALTER TABLE "show"."show_station_map" ADD FOREIGN KEY ("show_id") REFERENCES "show"."show" ("id");

ALTER TABLE "show"."live_chat" ADD FOREIGN KEY ("show_id") REFERENCES "show"."show" ("id");

ALTER TABLE "show"."live_chat_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "show"."live_chat" ("id");
