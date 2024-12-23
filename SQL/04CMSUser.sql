-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-23T05:40:26.994Z

CREATE SCHEMA "cms";

CREATE TABLE "cms"."cms_user" (
  "id" BIGSERIAL PRIMARY KEY,
  "first_name" varchar(500) NOT NULL,
  "last_name" varchar(500),
  "contact_number" varchar(500),
  "email" varchar(500) UNIQUE NOT NULL,
  "otp" varchar(500),
  "password" varchar(500),
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "is_admin" boolean DEFAULT false,
  "is_super_admin" boolean DEFAULT false,
  "last_login_device" text,
  "last_login_at" timestamptz,
  "last_login_ip" varchar(100),
  "last_login_geo_coordinates" JSONB,
  "mapped_cities_details" JSONB,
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

CREATE TABLE "cms"."cms_user_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (now()),
  "changes" JSONB
);

CREATE TABLE "cms"."session" (
  "id" BIGSERIAL PRIMARY KEY,
  "user_id" bigint,
  "expires_at" timestamptz NOT NULL,
  "created_at" timestamptz DEFAULT (now())
);

CREATE TABLE "cms"."session_history" (
  "id" BIGSERIAL PRIMARY KEY,
  "user_id" bigint,
  "expires_at" timestamptz NOT NULL,
  "created_at" timestamptz DEFAULT (now())
);

ALTER TABLE "cms"."cms_user_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "cms"."cms_user" ("id");

ALTER TABLE "cms"."session" ADD FOREIGN KEY ("user_id") REFERENCES "cms"."cms_user" ("id");

ALTER TABLE "cms"."session_history" ADD FOREIGN KEY ("user_id") REFERENCES "cms"."cms_user" ("id");
