-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2025-07-01T14:11:35.426Z

CREATE SCHEMA "master";

CREATE TABLE "master"."country" (
  "id" BIGSERIAL PRIMARY KEY,
  "country_code" varchar(5),
  "country_name" varchar(100) NOT NULL,
  "mobile_number_prefix" varchar(5),
  "is_active" boolean DEFAULT true
);

CREATE TABLE "master"."state" (
  "id" BIGSERIAL PRIMARY KEY,
  "state_name" varchar(250) NOT NULL,
  "country_id" bigint,
  "is_active" boolean DEFAULT true
);

CREATE TABLE "master"."city" (
  "id" BIGSERIAL PRIMARY KEY,
  "city_name" varchar(250) NOT NULL,
  "state_id" bigint,
  "country_id" bigint,
  "is_active" boolean DEFAULT true
);

CREATE TABLE "master"."platform" (
  "id" BIGSERIAL PRIMARY KEY,
  "platform_name" varchar(500) NOT NULL,
  "platform_type" varchar(500),
  "platform_url" text,
  "icon_url" text,
  "is_active" boolean DEFAULT true
);

CREATE TABLE "master"."language" (
  "id" BIGSERIAL PRIMARY KEY,
  "language_name" varchar(250) NOT NULL,
  "language_code" varchar(5),
  "native_name" varchar(250),
  "is_active" boolean DEFAULT true
);

CREATE TABLE "master"."banner" (
  "id" BIGSERIAL PRIMARY KEY,
  "title" varchar(1000) NOT NULL,
  "description" text,
  "image_url" text NOT NULL,
  "video_url" text NOT NULL,
  "mobile_image_url" text,
  "media_type" varchar(500),
  "weightage" int NOT NULL,
  "station_details" JSONB NOT NULL,
  "redirect_url" text,
  "status" varchar(20) DEFAULT 'Draft',
  "is_live" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now()),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz
);

CREATE TABLE "master"."banner_page" (
  "id" BIGSERIAL PRIMARY KEY,
  "page_name" varchar(1000) NOT NULL,
  "is_active" boolean DEFAULT true
);

CREATE TABLE "master"."banner_page_mapping" (
  "id" BIGSERIAL PRIMARY KEY,
  "banner_id" bigint,
  "banner_page_id" bigint,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now())
);

CREATE TABLE "master"."event_category" (
  "id" BIGSERIAL PRIMARY KEY,
  "category_name" varchar(1000) NOT NULL,
  "category_description" text,
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now())
);

CREATE TABLE "master"."talent_hunt_category" (
  "id" BIGSERIAL PRIMARY KEY,
  "category_name" varchar(1000) NOT NULL,
  "category_description" text,
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now())
);

CREATE TABLE "master"."config" (
  "id" varchar(500) PRIMARY KEY,
  "default_station_id" bigint,
  "international_default_station_id" bigint,
  "copyright_text" text,
  "updated_at" timestamptz,
  "audio_meta_title" text,
  "audio_meta_description" text,
  "audio_meta_keywords" text,
  "video_meta_title" text,
  "video_meta_description" text,
  "video_meta_keywords" text,
  "event_meta_title" text,
  "event_meta_description" text,
  "event_meta_keywords" text,
  "redline_meta_title" text,
  "redline_meta_description" text,
  "redline_meta_keywords" text
);

CREATE TABLE "master"."genre" (
  "id" BIGSERIAL PRIMARY KEY,
  "name" varchar(500) NOT NULL,
  "description" text,
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now()),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz
);

CREATE TABLE "master"."genre_ranking" (
  "id" BIGSERIAL PRIMARY KEY,
  "genre_id" bigint,
  "station_id" bigint,
  "subscriber_id" bigint,
  "rank" int NOT NULL,
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now()),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz
);

CREATE INDEX ON "master"."country" ("country_code");

CREATE UNIQUE INDEX ON "master"."banner_page_mapping" ("banner_id", "banner_page_id");

COMMENT ON COLUMN "master"."banner"."weightage" IS 'Priority weightage (1-n). Higher weightage means higher priority';

COMMENT ON COLUMN "master"."banner"."station_details" IS 'Array of { uid, station_id, station_name }';

COMMENT ON COLUMN "master"."banner"."status" IS 'For specifying "Draft", "Active"';

ALTER TABLE "master"."state" ADD FOREIGN KEY ("country_id") REFERENCES "master"."country" ("id");

ALTER TABLE "master"."city" ADD FOREIGN KEY ("state_id") REFERENCES "master"."state" ("id");

ALTER TABLE "master"."city" ADD FOREIGN KEY ("country_id") REFERENCES "master"."country" ("id");

ALTER TABLE "master"."banner_page_mapping" ADD FOREIGN KEY ("banner_id") REFERENCES "master"."banner" ("id");

ALTER TABLE "master"."banner_page_mapping" ADD FOREIGN KEY ("banner_page_id") REFERENCES "master"."banner_page" ("id");

ALTER TABLE "master"."genre_ranking" ADD FOREIGN KEY ("genre_id") REFERENCES "master"."genre" ("id");
