-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2025-07-01T14:11:46.644Z

CREATE SCHEMA "event";

CREATE TABLE "event"."event" (
  "id" BIGSERIAL PRIMARY KEY,
  "name" varchar(1000) NOT NULL,
  "event_category_detail" JSONB,
  "language_details" JSONB,
  "station_details" JSONB,
  "image_url" varchar(1000),
  "contact_number" varchar(20),
  "contact_email" varchar(500),
  "max_participants" int,
  "description" text,
  "registration_deadline" timestamptz,
  "start_date" timestamptz,
  "end_date" timestamptz,
  "start_time" time,
  "end_time" time,
  "age_restriction" varchar(20),
  "live_performance" varchar(50),
  "venue" text,
  "geo_coordinates" JSONB,
  "address_landmark" varchar(1000),
  "booking_price" decimal,
  "booking_url" text,
  "booking_button_text" varchar(500),
  "promotion_text" varchar(30),
  "artist_profile_details" JSONB,
  "faq_details" JSONB,
  "flashback_gallery" JSONB,
  "linked_events" JSONB,
  "meta_title" text,
  "meta_description" text,
  "meta_keywords" text,
  "status" varchar(20) DEFAULT 'Draft',
  "is_live" boolean DEFAULT false,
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

CREATE TABLE "event"."seo_keywords" (
  "id" BIGSERIAL PRIMARY KEY,
  "keyword" varchar(1000) UNIQUE NOT NULL,
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now())
);

COMMENT ON COLUMN "event"."event"."linked_events" IS 'Array of previous event IDs that this event is linked to';

COMMENT ON COLUMN "event"."event"."status" IS 'For specifying "Draft", "Active"';
