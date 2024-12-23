-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-23T12:32:57.061Z

CREATE SCHEMA "media";

CREATE TABLE "media"."media" (
  "id" BIGSERIAL PRIMARY KEY,
  "media_title" varchar(1000) NOT NULL,
  "media_url" text NOT NULL,
  "media_type" varchar(100),
  "media_category" JSONB,
  "media_genre" JSONB,
  "media_subgenre" JSONB,
  "artist_profile_details" JSONB,
  "rj_profile_details" JSONB,
  "published_at" timestamptz,
  "thumbnail_url" text,
  "duration" int,
  "description" text,
  "production_company_details" JSONB,
  "country_details" JSONB,
  "state_details" JSONB,
  "city_details" JSONB,
  "social_media_link" JSONB,
  "seo_keywords_details" JSONB,
  "status" varchar(20) DEFAULT 'Draft',
  "is_series" boolean DEFAULT false,
  "is_editor_choice" boolean DEFAULT false,
  "is_live" boolean DEFAULT false,
  "is_deleted" boolean DEFAULT false,
  "primary_group_tag_id" bigint,
  "primary_group_tag_name" varchar(250),
  "created_by" bigint,
  "created_by_name" varchar(500),
  "updated_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now()),
  "updated_by" bigint,
  "updated_at" timestamptz DEFAULT (now()),
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" timestamptz
);

CREATE TABLE "media"."media_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz,
  "changes" JSONB
);

CREATE TABLE "media"."media_tag" (
  "id" BIGSERIAL PRIMARY KEY,
  "tag_name" varchar(1000),
  "tag_description" text,
  "tag_popularity" int,
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now())
);

CREATE TABLE "media"."episodes" (
  "id" BIGSERIAL PRIMARY KEY,
  "media_id" bigint,
  "episode_title" varchar(1000) NOT NULL,
  "episode_number" int NOT NULL,
  "sequence_number" int NOT NULL,
  "duration" int,
  "published_at" timestamptz,
  "description" text,
  "thumbnail_url" text,
  "episode_media_url" text,
  "status" varchar(20) DEFAULT 'Active',
  "is_live" boolean DEFAULT false,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now()),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (now())
);

CREATE TABLE "media"."episodes_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (now()),
  "changes" JSONB
);

CREATE INDEX "idx_episodes_media_sequence" ON "media"."episodes" ("media_id", "sequence_number");

COMMENT ON COLUMN "media"."media"."media_url" IS 'if not a series, this will be the main media url';

COMMENT ON COLUMN "media"."media"."status" IS 'For specifying "Draft", "Active"';

COMMENT ON COLUMN "media"."episodes"."status" IS 'For specifying "Draft", "Active"';

ALTER TABLE "media"."media_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "media"."media" ("id");

ALTER TABLE "media"."episodes" ADD FOREIGN KEY ("media_id") REFERENCES "media"."media" ("id");

ALTER TABLE "media"."episodes_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "media"."episodes" ("id");
