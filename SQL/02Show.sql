-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-13T06:15:03.845Z

CREATE TABLE "show" (
  "id" BIGSERIAL PRIMARY KEY,
  "name" varchar(1000) NOT NULL,
  "description" text,
  "timings" JSONB,
  "show_thumbnail_image_url" text,
  "rj_details" JSON,
  "station_details" JSON,
  "is_station_wise" boolean DEFAULT false,
  "status" varchar(20) DEFAULT 'Draft',
  "is_live" boolean DEFAULT false,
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

CREATE TABLE "show_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (CURRENT_TIMESTAMP),
  "changes" JSONB
);

CREATE TABLE "show_station_map" (
  "id" BIGSERIAL PRIMARY KEY,
  "show_id" bigint,
  "station_id" bigint,
  "show_thumbnail_image_url" text,
  "description" text,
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

ALTER TABLE "show_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "show" ("id");

ALTER TABLE "show_station_map" ADD FOREIGN KEY ("show_id") REFERENCES "show" ("id");
