-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-24T06:00:14.674Z

CREATE SCHEMA "media";

CREATE TABLE "media"."media" (
  "id" BIGSERIAL PRIMARY KEY,
  "title" varchar(1000) NOT NULL,
  "media_url" text NOT NULL,
  "media_type" varchar(100),
  "genre_details" JSONB,
  "station_details" JSONB,
  "language_details" JSONB,
  "artist_profile_details" JSONB,
  "rj_profile_details" JSONB,
  "published_at" timestamptz,
  "thumbnail_url" text,
  "duration" int,
  "description" text,
  "social_media_links" JSONB,
  "seo_keywords" text,
  "is_series" boolean DEFAULT false,
  "is_editor_choice" boolean DEFAULT false,
  "status" varchar(20) DEFAULT 'Draft',
  "is_live" boolean DEFAULT false,
  "is_deleted" boolean DEFAULT false,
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

CREATE TABLE "media"."episodes" (
  "id" BIGSERIAL PRIMARY KEY,
  "media_id" bigint,
  "title" varchar(1000) NOT NULL,
  "url" text,
  "episode_number" int NOT NULL,
  "sequence_number" int NOT NULL,
  "duration" int,
  "published_at" timestamptz,
  "description" text,
  "thumbnail_url" text,
  "status" varchar(20) DEFAULT 'Active',
  "is_live" boolean DEFAULT false,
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
