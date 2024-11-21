-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-11-21T07:36:45.348Z

CREATE TABLE "live_event" (
  "id" BIGSERIAL PRIMARY KEY,
  "event_name" varchar(1000) NOT NULL,
  "event_type_details" JSON,
  "language_details" JSON,
  "event_contact_number" varchar(20),
  "event_contact_email" varchar(500),
  "max_participants" int,
  "event_language" varchar(100),
  "event_desc" text,
  "registration_deadline" datetime,
  "event_date_and_time" datetime NOT NULL,
  "geo_coordinates" JSON,
  "country_details" JSON,
  "state_details" JSON,
  "city_details" JSON,
  "location_other" varchar(250),
  "event_address" varchar(2000),
  "event_address_landmark" varchar(1000),
  "event_venue_gallery_image" JSON,
  "booking_price" decimal,
  "booking_url" text,
  "banner_details" JSON,
  "artist_profile_details" JSON,
  "promoter_details" JSON,
  "faq_details" JSON,
  "health_and_safety_details" JSON,
  "event_flashback_gallery_image" JSON,
  "seo_keywords_details" JSON,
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

CREATE TABLE "event_type" (
  "id" BIGSERIAL PRIMARY KEY,
  "event_type_name" varchar(100) UNIQUE NOT NULL,
  "description" varchar(1000),
  "event_rating" varchar(50),
  "is_active" bit NOT NULL DEFAULT 1,
  "is_deleted" bit NOT NULL DEFAULT 0,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE()),
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" datetime
);

CREATE TABLE "promoter" (
  "id" BIGSERIAL PRIMARY KEY,
  "promoter_type" varchar(100),
  "promoter_name" varchar(100),
  "promoter_logo_thumbnail_image_url" text,
  "promoter_logo_url" text,
  "bio" text,
  "gallery_image" JSON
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
  "is_active" bit NOT NULL DEFAULT 1,
  "is_deleted" bit NOT NULL DEFAULT 0,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" datetime DEFAULT (GETDATE())
);
