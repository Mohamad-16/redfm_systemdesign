-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-11-21T07:36:41.450Z

CREATE TABLE "country" (
  "id" BIGSERIAL,
  "country_code" varchar(5),
  "country_name" varchar(100) NOT NULL,
  "mobile_number_prefix" varchar(5),
  "is_active" bit NOT NULL DEFAULT 1,
  "is_deleted" bit NOT NULL DEFAULT 0,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE()),
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" datetime,
  PRIMARY KEY ("id", "country_code")
);

CREATE TABLE "state" (
  "id" BIGSERIAL PRIMARY KEY,
  "state_name" varchar(250) NOT NULL,
  "region_id" bigint,
  "country_id" bigint,
  "is_active" bit NOT NULL DEFAULT 1,
  "is_deleted" bit NOT NULL DEFAULT 0,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE()),
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" datetime
);

CREATE TABLE "city" (
  "id" BIGSERIAL PRIMARY KEY,
  "city_name" varchar(250) NOT NULL,
  "state_id" bigint,
  "region_id" bigint,
  "country_id" bigint,
  "mapped_regions_details" JSON,
  "is_active" bit NOT NULL DEFAULT 1,
  "is_deleted" bit NOT NULL DEFAULT 0,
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

CREATE TABLE "region" (
  "id" BIGSERIAL PRIMARY KEY,
  "region_name" varchar(250) NOT NULL,
  "country_id" bigint,
  "mapped_no_of_cities" int,
  "mapped_cities_details" JSON,
  "is_active" bit NOT NULL DEFAULT 1,
  "is_deleted" bit NOT NULL DEFAULT 0,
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

CREATE TABLE "language" (
  "id" BIGSERIAL PRIMARY KEY,
  "language_name" varchar(250) NOT NULL,
  "is_active" bit NOT NULL DEFAULT 1,
  "is_deleted" bit NOT NULL DEFAULT 0,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE()),
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" datetime
);

CREATE TABLE "platform" (
  "id" BIGSERIAL PRIMARY KEY,
  "platform_name" varchar(500) NOT NULL,
  "is_active" bit NOT NULL DEFAULT 1,
  "is_deleted" bit NOT NULL DEFAULT 0,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE()),
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" datetime
);

CREATE TABLE "banner" (
  "id" BIGSERIAL PRIMARY KEY,
  "banner_name" varchar(1000) NOT NULL,
  "banner_image_url" text NOT NULL,
  "banner_video_url" text,
  "banner_page_details" JSON,
  "banner_section_details" JSON,
  "banner_order" int,
  "banner_call_to_action_url" text,
  "start_date" datetime NOT NULL,
  "end_date" datetime NOT NULL,
  "country_details" JSON,
  "state_details" JSON,
  "city_details" JSON,
  "seo_keywords_details" JSON,
  "is_draft" bit NOT NULL DEFAULT 0,
  "is_active" bit NOT NULL DEFAULT 0,
  "is_deleted" bit NOT NULL DEFAULT 0,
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

CREATE TABLE "banner_page" (
  "id" BIGSERIAL PRIMARY KEY,
  "page_name" varchar(1000) NOT NULL,
  "is_active" bit NOT NULL DEFAULT 1,
  "is_deleted" bit NOT NULL DEFAULT 0,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE())
);

CREATE TABLE "banner_section" (
  "id" BIGSERIAL PRIMARY KEY,
  "section_name" varchar(1000) NOT NULL,
  "is_active" bit NOT NULL DEFAULT 1,
  "is_deleted" bit NOT NULL DEFAULT 0,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE())
);

CREATE TABLE "seo_keywords" (
  "id" BIGSERIAL PRIMARY KEY,
  "keyword" varchar(1000) UNIQUE NOT NULL,
  "is_active" bit NOT NULL DEFAULT 1,
  "is_deleted" bit NOT NULL DEFAULT 0,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE())
);

CREATE TABLE "config" (
  "default_station_id" bigint,
  "international_default_station_id" bigint,
  "meta_description" text NOT NULL,
  "meta_keywords" text NOT NULL,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE())
);

ALTER TABLE "state" ADD FOREIGN KEY ("region_id") REFERENCES "region" ("id");

ALTER TABLE "state" ADD FOREIGN KEY ("country_id") REFERENCES "country" ("id");

ALTER TABLE "city" ADD FOREIGN KEY ("state_id") REFERENCES "state" ("id");

ALTER TABLE "city" ADD FOREIGN KEY ("region_id") REFERENCES "region" ("id");

ALTER TABLE "city" ADD FOREIGN KEY ("country_id") REFERENCES "country" ("id");

ALTER TABLE "region" ADD FOREIGN KEY ("country_id") REFERENCES "country" ("id");
