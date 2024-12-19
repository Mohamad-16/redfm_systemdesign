-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-18T15:19:28.578Z

CREATE TABLE "event" (
  "id" BIGSERIAL PRIMARY KEY,
  "name" varchar(1000) NOT NULL,
  "event_category_detail" JSON,
  "language_details" JSON,
  "contact_number" varchar(20),
  "contact_email" varchar(500),
  "max_participants" int,
  "desc" text,
  "registration_deadline" timestamptz,
  "start_date" date,
  "end_date" date,
  "start_time" time,
  "end_time" time,
  "age_restriction" varchar(20),
  "venue" JSON,
  "geo_coordinates" JSON,
  "address_landmark" varchar(1000),
  "booking_price" decimal,
  "booking_url" text,
  "booking_button_text" varchar(500),
  "promotion_text" varchar(30),
  "artist_profile_details" JSON,
  "faq_details" JSON,
  "flashback_gallery" JSON,
  "seo_keywords_details" JSON,
  "linked_events" JSON,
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

CREATE TABLE "faq" (
  "id" BIGSERIAL PRIMARY KEY,
  "faq_question" varchar(1000),
  "faq_answer" text
);

CREATE TABLE "health_and_safety" (
  "id" BIGSERIAL PRIMARY KEY,
  "health_and_safety_question" varchar(1000),
  "health_and_safety_answer" text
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

COMMENT ON COLUMN "event"."linked_events" IS 'Array of previous event IDs that this event is linked to';
