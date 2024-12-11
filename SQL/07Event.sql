-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-11T06:41:40.177Z

CREATE TABLE "live_event" (
  "id" BIGSERIAL PRIMARY KEY,
  "name" varchar(1000) NOT NULL,
  "event_type_details" JSON,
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
  "geo_coordinates" JSON,
  "country_details" JSON,
  "state_details" JSON,
  "city_details" JSON,
  "location_other" varchar(250),
  "address" varchar(2000),
  "address_landmark" varchar(1000),
  "venue_gallery_image" JSON,
  "booking_price" decimal,
  "booking_url" text,
  "booking_button_text" varchar(500),
  "promotion_text" varchar(30),
  "banner_details" JSON,
  "artist_profile_details" JSON,
  "faq_details" JSON,
  "flashback_gallery_image" JSON,
  "seo_keywords_details" JSON,
  "status" varchar(20) DEFAULT 'Draft',
  "is_live" boolean DEFAULT false,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (CURRENT_TIMESTAMP),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz,
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" timestamptz
);

CREATE TABLE "event_type" (
  "id" BIGSERIAL PRIMARY KEY,
  "event_type_name" varchar(100) UNIQUE NOT NULL,
  "description" varchar(1000),
  "event_rating" varchar(50),
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (CURRENT_TIMESTAMP),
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
  "created_at" timestamptz DEFAULT (CURRENT_TIMESTAMP)
);
