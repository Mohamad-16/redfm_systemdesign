  -- SQL dump generated using DBML (dbml.dbdiagram.io)
  -- Database: PostgreSQL
  -- Generated at: 2024-12-21T09:50:33.265Z

  CREATE SCHEMA "station";

  CREATE TABLE "station"."station" (
    "id" BIGSERIAL PRIMARY KEY,
    "name" varchar(500),
    "logo_url" text,
    "logo_footer_url" text,
    "thumbnail_logo_url" text,
    "address" varchar(2000),
    "phone_number" varchar(500),
    "contact_number_details" JSON,
    "geo_coordinates" JSON,
    "rj_details" JSONB,
    "language_details" JSONB,
    "show_details" JSONB,
    "country_details" JSONB,
    "state_details" JSONB,
    "city_details" JSONB,
    "address_landmark" varchar(1000),
    "pin" varchar(20),
    "social_media_link" JSONB,
    "seo_keywords_details" JSONB,
    "is_active" boolean DEFAULT false,
    "is_deleted" boolean DEFAULT false,
    "created_by" bigint,
    "created_by_name" varchar(500),
    "created_at" timestamptz DEFAULT (now()),
    "updated_by" bigint,
    "updated_by_name" varchar(500),
    "updated_at" timestamptz DEFAULT (now()),
    "deleted_by" bigint,
    "deleted_by_name" varchar(500),
    "deleted_at" timestamptz
  );

  CREATE TABLE "station"."station_audit" (
    "id" BIGSERIAL PRIMARY KEY,
    "audited_id" bigint,
    "updated_by" bigint,
    "updated_by_name" varchar(500),
    "updated_at" timestamptz DEFAULT (now()),
    "changes" JSONB
  );

  CREATE TABLE "station"."seo_keywords" (
    "id" BIGSERIAL PRIMARY KEY,
    "keyword" varchar(1000) UNIQUE NOT NULL,
    "is_active" boolean DEFAULT true,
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

  CREATE TABLE "station"."user_station_role_map" (
    "id" bigserial PRIMARY KEY,
    "user_id" bigint,
    "station_id" bigint,
    "role_id" bigint,
    "is_active" boolean DEFAULT true,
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

  CREATE TABLE "station"."role" (
    "id" BIGSERIAL PRIMARY KEY,
    "role_name" varchar(100) UNIQUE NOT NULL,
    "description" varchar(1000),
    "is_active" boolean DEFAULT true,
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

  CREATE TABLE "station"."role_audit" (
    "id" BIGSERIAL PRIMARY KEY,
    "audited_id" bigint,
    "updated_by" bigint,
    "updated_by_name" varchar(500),
    "updated_at" timestamptz DEFAULT (now()),
    "changes" JSONB
  );

  CREATE TABLE "station"."permission_group" (
    "id" BIGSERIAL PRIMARY KEY,
    "group_name" varchar(100) NOT NULL,
    "display_order" int NOT NULL,
    "is_active" boolean DEFAULT true
  );

  CREATE TABLE "station"."permission" (
    "id" BIGSERIAL PRIMARY KEY,
    "group_id" bigint,
    "permission_id" varchar(100) UNIQUE NOT NULL,
    "display_name" varchar(100) NOT NULL,
    "description" varchar(1000),
    "display_order" int NOT NULL,
    "is_active" boolean DEFAULT true
  );

  CREATE TABLE "station"."role_permission" (
    "id" BIGSERIAL PRIMARY KEY,
    "role_id" bigint,
    "permission_id" bigint,
    "is_active" boolean DEFAULT true
  );

  CREATE TABLE "station"."group_tag" (
    "id" BIGSERIAL PRIMARY KEY,
    "name" varchar(250) NOT NULL,
    "is_active" boolean NOT NULL DEFAULT false,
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

  CREATE TABLE "station"."station_group_tag_map" (
    "id" BIGSERIAL PRIMARY KEY,
    "station_id" bigint,
    "group_tag_id" bigint,
    "is_active" boolean DEFAULT true,
    "is_deleted" boolean DEFAULT false,
    "created_by" bigint,
    "created_by_name" varchar(500),
    "created_at" timestamptz DEFAULT (now())
  );

  ALTER TABLE "station"."station_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "station"."station" ("id");

  ALTER TABLE "station"."user_station_role_map" ADD FOREIGN KEY ("station_id") REFERENCES "station"."station" ("id");

  ALTER TABLE "station"."user_station_role_map" ADD FOREIGN KEY ("role_id") REFERENCES "station"."role" ("id");

  ALTER TABLE "station"."role_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "station"."role" ("id");

  ALTER TABLE "station"."permission" ADD FOREIGN KEY ("group_id") REFERENCES "station"."permission_group" ("id");

  ALTER TABLE "station"."role_permission" ADD FOREIGN KEY ("role_id") REFERENCES "station"."role" ("id");

  ALTER TABLE "station"."role_permission" ADD FOREIGN KEY ("permission_id") REFERENCES "station"."permission" ("id");

  ALTER TABLE "station"."station_group_tag_map" ADD FOREIGN KEY ("station_id") REFERENCES "station"."station" ("id");

  ALTER TABLE "station"."station_group_tag_map" ADD FOREIGN KEY ("group_tag_id") REFERENCES "station"."group_tag" ("id");
