-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-11T06:41:34.880Z

CREATE TABLE "cms_user" (
  "id" BIGSERIAL PRIMARY KEY,
  "contact_number" varchar(500),
  "email" varchar(500) UNIQUE NOT NULL,
  "password" varchar(500),
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "last_login_device" text,
  "last_login_at" timestamptz,
  "last_login_ip" varchar(100),
  "last_login_geo_coordinates" JSON,
  "mapped_cities_details" JSON,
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

CREATE TABLE "cms_user_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (CURRENT_TIMESTAMP),
  "changes" JSONB
);

ALTER TABLE "cms_user_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "cms_user" ("id");
