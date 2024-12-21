-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-21T05:57:33.932Z

CREATE TABLE "competition" (
  "id" BIGSERIAL PRIMARY KEY,
  "title" varchar(1000) NOT NULL,
  "category_detail" JSON,
  "description" text,
  "terms_and_conditions" text,
  "competition_image_url" text,
  "competition_video_url" text,
  "competition_url" text,
  "competition_address_details" JSON,
  "entry_start_date" timestamptz NOT NULL,
  "entry_end_date" timestamptz NOT NULL,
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

CREATE TABLE "participant" (
  "id" BIGSERIAL PRIMARY KEY,
  "competition_id" bigint,
  "participant_name" varchar(1000) NOT NULL,
  "participant_email" varchar(1000),
  "participant_contact_number" varchar(1000),
  "country_details" JSON,
  "state_details" JSON,
  "city_details" JSON,
  "submission_url" text,
  "submission_comment" text,
  "status" varchar(20) DEFAULT 'Pending',
  "vote_count" bigint,
  "is_active" boolean DEFAULT false,
  "is_deleted" boolean DEFAULT false,
  "created_at" timestamptz DEFAULT (now())
);

CREATE TABLE "competition_result" (
  "id" BIGSERIAL PRIMARY KEY,
  "competition_id" bigint,
  "participant_id" bigint,
  "position" int,
  "created_at" timestamptz DEFAULT (now())
);

ALTER TABLE "participant" ADD FOREIGN KEY ("competition_id") REFERENCES "competition" ("id");

ALTER TABLE "competition_result" ADD FOREIGN KEY ("competition_id") REFERENCES "competition" ("id");

ALTER TABLE "competition_result" ADD FOREIGN KEY ("participant_id") REFERENCES "participant" ("id");
