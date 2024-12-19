-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-18T15:19:36.444Z

CREATE TABLE "media" (
  "id" BIGSERIAL PRIMARY KEY,
  "media_title" varchar(1000) NOT NULL,
  "media_url" text NOT NULL,
  "media_type" varchar(100),
  "media_category" JSON,
  "media_genre" JSON,
  "media_subgenre" JSON,
  "artist_profile_details" JSON,
  "published_at" timestamptz,
  "thumbnail_url" text,
  "duration" int,
  "description" text,
  "production_company_details" JSON,
  "director_details" JSON,
  "producer_details" JSON,
  "writer_details" JSON,
  "cast_details" JSON,
  "country_details" JSON,
  "state_details" JSON,
  "city_details" JSON,
  "social_media_link" JSON,
  "seo_keywords_details" JSON,
  "status" varchar(20) DEFAULT 'Draft',
  "is_featured" boolean DEFAULT false,
  "is_editor_choice" boolean DEFAULT false,
  "is_live" boolean DEFAULT false,
  "is_deleted" boolean DEFAULT false,
  "primary_group_tag_id" bigint,
  "primary_group_tag_name" varchar(250),
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now()),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (now()),
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" timestamptz,
  "is_series" boolean DEFAULT false
);

CREATE TABLE "media_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz,
  "changes" JSONB
);

CREATE TABLE "media_tag" (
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

CREATE TABLE "seo_keywords" (
  "id" BIGSERIAL PRIMARY KEY,
  "keyword" varchar(1000) UNIQUE NOT NULL,
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now())
);

CREATE TABLE "episodes" (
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
  "status" varchar(20) DEFAULT 'Draft',
  "is_live" boolean DEFAULT false,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now()),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (now())
);

CREATE TABLE "episodes_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (now()),
  "changes" JSONB
);

CREATE INDEX "idx_episodes_media_sequence" ON "episodes" ("media_id", "sequence_number");

ALTER TABLE "media_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "media" ("id");

ALTER TABLE "episodes" ADD FOREIGN KEY ("media_id") REFERENCES "media" ("id");

ALTER TABLE "episodes_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "episodes" ("id");
