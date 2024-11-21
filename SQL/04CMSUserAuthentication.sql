-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-11-21T07:36:39.600Z

CREATE TABLE "cms_user" (
  "id" BIGSERIAL PRIMARY KEY,
  "cms_user_name" varchar(500) NOT NULL,
  "contact_number" varchar(500),
  "email" varchar(500) UNIQUE NOT NULL,
  "password" varchar(500),
  "is_active" bit NOT NULL DEFAULT 1,
  "is_deleted" bit NOT NULL DEFAULT 0,
  "last_login_device" text,
  "last_login_at" datetime,
  "last_login_ip" varchar(100),
  "last_login_geo_coordinates" JSON,
  "mapped_cities_details" JSON,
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

CREATE TABLE "cms_user_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" datetime DEFAULT (GETDATE()),
  "changes" JSONB
);

ALTER TABLE "cms_user_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "cms_user" ("id");
