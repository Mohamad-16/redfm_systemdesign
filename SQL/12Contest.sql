-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2025-07-01T14:12:12.392Z

CREATE SCHEMA "contest";

CREATE TABLE "contest"."talent_hunt" (
  "id" BIGSERIAL PRIMARY KEY,
  "title" varchar(1000) NOT NULL,
  "category_detail" JSONB,
  "description" text,
  "terms_and_conditions" text,
  "entry_start_date" timestamptz,
  "entry_end_date" timestamptz,
  "contest_end_date" timestamptz,
  "station_details" JSONB,
  "cover_image_url" text,
  "mobile_cover_image_url" text,
  "meta_title" text,
  "meta_description" text,
  "meta_keywords" text,
  "status" varchar(20) DEFAULT 'Draft',
  "is_active" boolean DEFAULT false,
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

CREATE TABLE "contest"."participant" (
  "id" BIGSERIAL PRIMARY KEY,
  "talent_hunt_id" bigint,
  "name" varchar(1000) NOT NULL,
  "email" varchar(1000),
  "contact_number" varchar(1000),
  "country_details" JSONB,
  "state_details" JSONB,
  "city_details" JSONB,
  "submission_url" text,
  "submission_comment" text,
  "status" varchar(20) DEFAULT 'Registered',
  "vote_count" bigint,
  "is_active" boolean DEFAULT false,
  "is_deleted" boolean DEFAULT false,
  "created_at" timestamptz DEFAULT (now()),
  "updated_at" timestamptz,
  "deleted_at" timestamptz
);

COMMENT ON COLUMN "contest"."talent_hunt"."status" IS 'For specifying "Draft", "Registration", "Voting", "Completed"';

COMMENT ON COLUMN "contest"."participant"."status" IS 'For specifying "Registered", "Shortlisted", "Rejected","Winner';

ALTER TABLE "contest"."participant" ADD FOREIGN KEY ("talent_hunt_id") REFERENCES "contest"."talent_hunt" ("id");
