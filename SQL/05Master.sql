-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-18T15:19:23.751Z

CREATE TABLE "country" (
  "id" BIGSERIAL,
  "country_code" varchar(5),
  "country_name" varchar(100) NOT NULL,
  "mobile_number_prefix" varchar(5),
  "is_active" boolean DEFAULT true,
  PRIMARY KEY ("id", "country_code")
);

CREATE TABLE "state" (
  "id" BIGSERIAL PRIMARY KEY,
  "state_name" varchar(250) NOT NULL,
  "country_id" bigint,
  "is_active" boolean DEFAULT true
);

CREATE TABLE "city" (
  "id" BIGSERIAL PRIMARY KEY,
  "city_name" varchar(250) NOT NULL,
  "state_id" bigint,
  "country_id" bigint,
  "is_active" boolean DEFAULT true
);

CREATE TABLE "social_platform" (
  "id" BIGSERIAL PRIMARY KEY,
  "platform_name" varchar(500) NOT NULL,
  "is_active" boolean DEFAULT true
);

CREATE TABLE "language" (
  "id" BIGSERIAL PRIMARY KEY,
  "language_name" varchar(250) NOT NULL,
  "language_code" varchar(5),
  "native_name" varchar(250),
  "is_active" boolean DEFAULT true
);

CREATE TABLE "banner" (
  "id" BIGSERIAL PRIMARY KEY,
  "title" varchar(1000) NOT NULL,
  "description" text,
  "image_url" text NOT NULL,
  "banner_page_id" bigint,
  "weightage" int NOT NULL,
  "station_details" JSON NOT NULL,
  "redirect_url" text,
  "start_date" datetime NOT NULL,
  "end_date" datetime NOT NULL,
  "status" varchar(20) DEFAULT 'Draft',
  "is_live" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE()),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" datetime
);

CREATE TABLE "banner_page" (
  "id" BIGSERIAL PRIMARY KEY,
  "page_name" varchar(1000) NOT NULL,
  "is_active" boolean DEFAULT true
);

CREATE TABLE "event_category" (
  "id" BIGSERIAL PRIMARY KEY,
  "category_name" varchar(1000) NOT NULL,
  "category_description" text,
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE())
);

CREATE TABLE "talent_hunt_category" (
  "id" BIGSERIAL PRIMARY KEY,
  "category_name" varchar(1000) NOT NULL,
  "category_description" text,
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE())
);

CREATE TABLE "seo_keywords" (
  "id" BIGSERIAL PRIMARY KEY,
  "keyword" varchar(1000) UNIQUE NOT NULL,
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE())
);

CREATE TABLE "config" (
  "default_station_id" bigint,
  "international_default_station_id" bigint,
  "meta_description" text NOT NULL,
  "meta_keywords" text NOT NULL,
  "updated_at" datetime
);

CREATE TABLE "genre" (
  "id" BIGSERIAL PRIMARY KEY,
  "name" varchar(500) NOT NULL,
  "description" text,
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE()),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" datetime
);

CREATE TABLE "genre_ranking" (
  "id" BIGSERIAL PRIMARY KEY,
  "genre_id" bigint,
  "station_id" bigint,
  "subscriber_id" bigint,
  "rank" int NOT NULL,
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE()),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" datetime
);

COMMENT ON COLUMN "banner"."weightage" IS 'Priority weightage (1-n). Higher weightage means higher priority';

COMMENT ON COLUMN "banner"."station_details" IS 'Array of { uid, station_id, station_name }';

ALTER TABLE "state" ADD FOREIGN KEY ("country_id") REFERENCES "country" ("id");

ALTER TABLE "city" ADD FOREIGN KEY ("state_id") REFERENCES "state" ("id");

ALTER TABLE "city" ADD FOREIGN KEY ("country_id") REFERENCES "country" ("id");

ALTER TABLE "banner" ADD FOREIGN KEY ("banner_page_id") REFERENCES "banner_page" ("id");

ALTER TABLE "genre_ranking" ADD FOREIGN KEY ("genre_id") REFERENCES "genre" ("id");
