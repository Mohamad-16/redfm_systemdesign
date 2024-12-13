-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-13T06:15:24.058Z

CREATE TABLE "redline" (
  "id" BIGSERIAL PRIMARY KEY,
  "thumbnail_url" text,
  "title" varchar(1000) NOT NULL,
  "description" text,
  "category" varchar(1000),
  "station_details" JSON,
  "published_at" timestamptz,
  "redirect_url" text,
  "status" varchar(20) DEFAULT 'Draft',
  "is_featured" boolean DEFAULT false,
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
