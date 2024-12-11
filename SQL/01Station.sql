-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-11T10:58:16.459Z

CREATE TABLE "station" (
  "id" BIGSERIAL PRIMARY KEY,
  "name" varchar(500),
  "logo_url" text,
  "logo_footer_url" text,
  "thumbnail_logo_url" text,
  "address" varchar(2000),
  "phone_number" varchar(500),
  "contact_number_details" JSON,
  "geo_coordinates" JSON,
  "artist_profile_details" JSON,
  "language_details" JSON,
  "show_details" JSON,
  "country_details" JSON,
  "state_details" JSON,
  "city_details" JSON,
  "address_landmark" varchar(1000),
  "pin" varchar(20),
  "social_media_link" JSON,
  "seo_keywords_details" JSON,
  "is_active" boolean DEFAULT false,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (CURRENT_TIMESTAMP),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (CURRENT_TIMESTAMP),
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" timestamptz
);

CREATE TABLE "station_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (CURRENT_TIMESTAMP),
  "changes" JSONB
);

CREATE TABLE "seo_keywords" (
  "id" BIGSERIAL PRIMARY KEY,
  "keyword" varchar(1000) UNIQUE NOT NULL,
  "is_active" boolean DEFAULT true,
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

CREATE TABLE "user_station_role_map" (
  "id" bigserial PRIMARY KEY,
  "user_id" bigint,
  "station_id" bigint,
  "role_id" bigint,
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

CREATE TABLE "role" (
  "id" BIGSERIAL PRIMARY KEY,
  "role_name" varchar(100) UNIQUE NOT NULL,
  "description" varchar(1000),
  "access" JSON,
  "is_active" boolean DEFAULT true,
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

CREATE TABLE "role_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (CURRENT_TIMESTAMP),
  "changes" JSONB
);

CREATE TABLE "permission_group" (
  "id" BIGSERIAL PRIMARY KEY,
  "group_name" varchar(100) NOT NULL,
  "display_order" int NOT NULL,
  "is_active" boolean DEFAULT true
);

CREATE TABLE "permission" (
  "id" BIGSERIAL PRIMARY KEY,
  "group_id" bigint,
  "permission_id" varchar(100) UNIQUE NOT NULL,
  "display_name" varchar(100) NOT NULL,
  "description" varchar(1000),
  "display_order" int NOT NULL,
  "is_active" boolean DEFAULT true
);

CREATE TABLE "role_permission" (
  "id" BIGSERIAL PRIMARY KEY,
  "role_id" bigint,
  "permission_id" bigint,
  "is_active" boolean DEFAULT true
);

CREATE TABLE "region" (
  "id" BIGSERIAL PRIMARY KEY,
  "region_name" varchar(250) NOT NULL,
  "is_active" boolean NOT NULL DEFAULT false,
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

CREATE TABLE "station_region_map" (
  "id" BIGSERIAL PRIMARY KEY,
  "region_id" bigint,
  "station_id" bigint,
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

ALTER TABLE "station_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "station" ("id");

ALTER TABLE "user_station_role_map" ADD FOREIGN KEY ("station_id") REFERENCES "station" ("id");

ALTER TABLE "user_station_role_map" ADD FOREIGN KEY ("role_id") REFERENCES "role" ("id");

ALTER TABLE "role_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "role" ("id");

ALTER TABLE "permission" ADD FOREIGN KEY ("group_id") REFERENCES "permission_group" ("id");

ALTER TABLE "role_permission" ADD FOREIGN KEY ("role_id") REFERENCES "role" ("id");

ALTER TABLE "role_permission" ADD FOREIGN KEY ("permission_id") REFERENCES "permission" ("id");

ALTER TABLE "station_region_map" ADD FOREIGN KEY ("region_id") REFERENCES "region" ("id");

ALTER TABLE "station_region_map" ADD FOREIGN KEY ("station_id") REFERENCES "station" ("id");
