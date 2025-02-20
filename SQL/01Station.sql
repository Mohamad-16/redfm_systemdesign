-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2025-02-18T11:20:27.844Z
CREATE SCHEMA "station";

CREATE TABLE
  "station"."station" (
    "id" BIGSERIAL PRIMARY KEY,
    "name" varchar(500),
    "frequency" varchar(100),
    "tagline" varchar(1000),
    "logo_url" text,
    "logo_footer_url" text,
    "thumbnail_logo_url" text,
    "phone_number" varchar(30),
    "whatsapp_number" varchar(30),
    "is_active" boolean,
    "geo_coordinates" JSONB,
    "rj_details" JSONB,
    "language_details" JSONB,
    "show_details" JSONB,
    "country_detail" JSONB,
    "state_detail" JSONB,
    "city_detail" JSONB,
    "address" varchar(2000),
    "address_landmark" varchar(1000),
    "pin" varchar(20),
    "social_media_link" JSONB,
    "seo_description" text,
    "seo_keywords" text,
    "is_deleted" boolean DEFAULT false,
    "created_by" bigint,
    "created_by_name" varchar(500),
    "created_at" timestamptz DEFAULT (now ()),
    "updated_by" bigint,
    "updated_by_name" varchar(500),
    "updated_at" timestamptz DEFAULT (now ()),
    "deleted_by" bigint,
    "deleted_by_name" varchar(500),
    "deleted_at" timestamptz
  );

CREATE TABLE
  "station"."station_audit" (
    "id" BIGSERIAL PRIMARY KEY,
    "audited_id" bigint,
    "updated_by" bigint,
    "updated_by_name" varchar(500),
    "updated_at" timestamptz DEFAULT (now ()),
    "changes" JSONB
  );

CREATE TABLE
  "station"."user_station_role_map" (
    "id" bigserial PRIMARY KEY,
    "user_id" bigint,
    "station_id" bigint,
    "role_id" bigint,
    "is_active" boolean DEFAULT true,
    "created_by" bigint,
    "created_by_name" varchar(500),
    "created_at" timestamptz DEFAULT (now ()),
    "updated_by" bigint,
    "updated_by_name" varchar(500),
    "updated_at" timestamptz,
    "deleted_by" bigint,
    "deleted_by_name" varchar(500),
    "deleted_at" timestamptz
  );

CREATE TABLE
  "station"."role" (
    "id" BIGSERIAL PRIMARY KEY,
    "role_name" varchar(100) UNIQUE NOT NULL,
    "description" varchar(1000),
    "is_active" boolean DEFAULT true,
    "is_deleted" boolean DEFAULT false,
    "created_by" bigint,
    "created_by_name" varchar(500),
    "created_at" timestamptz DEFAULT (now ()),
    "updated_by" bigint,
    "updated_by_name" varchar(500),
    "updated_at" timestamptz,
    "deleted_by" bigint,
    "deleted_by_name" varchar(500),
    "deleted_at" timestamptz
  );

CREATE TABLE
  "station"."role_audit" (
    "id" BIGSERIAL PRIMARY KEY,
    "audited_id" bigint,
    "updated_by" bigint,
    "updated_by_name" varchar(500),
    "updated_at" timestamptz DEFAULT (now ()),
    "changes" JSONB
  );

CREATE TABLE
  "station"."permission_group" (
    "id" BIGSERIAL PRIMARY KEY,
    "group_name" varchar(100) NOT NULL,
    "display_order" int NOT NULL,
    "is_active" boolean DEFAULT true
  );

CREATE TABLE
  "station"."permission" (
    "id" BIGSERIAL PRIMARY KEY,
    "group_id" bigint,
    "permission_id" varchar(100) UNIQUE NOT NULL,
    "display_name" varchar(100) NOT NULL,
    "description" varchar(1000),
    "display_order" int NOT NULL,
    "is_active" boolean DEFAULT true
  );

CREATE TABLE
  "station"."role_permission" (
    "id" BIGSERIAL PRIMARY KEY,
    "role_id" bigint,
    "permission_id" bigint,
    "is_active" boolean DEFAULT true
  );

CREATE TABLE
  "station"."group_tag" (
    "id" BIGSERIAL PRIMARY KEY,
    "name" varchar(250) NOT NULL,
    "is_active" boolean NOT NULL DEFAULT false,
    "is_deleted" boolean DEFAULT false,
    "created_by" bigint,
    "created_by_name" varchar(500),
    "created_at" timestamptz DEFAULT (now ()),
    "updated_by" bigint,
    "updated_by_name" varchar(500),
    "updated_at" timestamptz,
    "deleted_by" bigint,
    "deleted_by_name" varchar(500),
    "deleted_at" timestamptz
  );

CREATE TABLE
  "station"."station_group_tag_map" (
    "id" BIGSERIAL PRIMARY KEY,
    "station_id" bigint,
    "group_tag_id" bigint,
    "is_active" boolean DEFAULT true,
    "created_by" bigint,
    "created_by_name" varchar(500),
    "created_at" timestamptz DEFAULT (now ())
  );

CREATE UNIQUE INDEX ON "station"."role_permission" ("role_id", "permission_id");

COMMENT ON COLUMN "station"."station"."is_active" IS 'Whether the station is active or not';

ALTER TABLE "station"."station_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "station"."station" ("id");

ALTER TABLE "station"."user_station_role_map" ADD FOREIGN KEY ("station_id") REFERENCES "station"."station" ("id");

ALTER TABLE "station"."user_station_role_map" ADD FOREIGN KEY ("role_id") REFERENCES "station"."role" ("id");

ALTER TABLE "station"."role_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "station"."role" ("id");

ALTER TABLE "station"."permission" ADD FOREIGN KEY ("group_id") REFERENCES "station"."permission_group" ("id");

ALTER TABLE "station"."role_permission" ADD FOREIGN KEY ("role_id") REFERENCES "station"."role" ("id");

ALTER TABLE "station"."role_permission" ADD FOREIGN KEY ("permission_id") REFERENCES "station"."permission" ("id");

ALTER TABLE "station"."station_group_tag_map" ADD FOREIGN KEY ("station_id") REFERENCES "station"."station" ("id");

ALTER TABLE "station"."station_group_tag_map" ADD FOREIGN KEY ("group_tag_id") REFERENCES "station"."group_tag" ("id");