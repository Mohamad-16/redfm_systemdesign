-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-13T06:15:28.056Z

CREATE TABLE "quiz" (
  "id" BIGSERIAL PRIMARY KEY,
  "title" varchar(1000) NOT NULL,
  "description" text,
  "thumbnail_image_url" text,
  "topic_type_details" JSON,
  "topic_url" text,
  "quiz_start_date" timestamptz NOT NULL,
  "quiz_end_date" timestamptz NOT NULL,
  "station_details" JSON,
  "language_details" JSON,
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" varchar(100),
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (CURRENT_TIMESTAMP),
  "updated_by" varchar(100),
  "updated_by_name" varchar(500),
  "updated_at" timestamptz,
  "deleted_by" varchar(100),
  "deleted_by_name" varchar(500),
  "deleted_at" timestamptz
);

CREATE TABLE "quiz_question" (
  "id" BIGSERIAL PRIMARY KEY,
  "quiz_id" bigint,
  "question_text" varchar(1000) NOT NULL,
  "question_type" varchar(50) NOT NULL,
  "question_order" int NOT NULL,
  "options" JSON,
  "correct_option_id" int NOT NULL,
  "points" int NOT NULL DEFAULT 10,
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" varchar(100),
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (CURRENT_TIMESTAMP),
  "updated_by" varchar(100),
  "updated_by_name" varchar(500),
  "updated_at" timestamptz,
  "deleted_by" varchar(100),
  "deleted_by_name" varchar(500),
  "deleted_at" timestamptz
);

CREATE TABLE "quiz_response" (
  "id" BIGSERIAL PRIMARY KEY,
  "quiz_id" bigint,
  "question_id" bigint,
  "selected_option_id" int NOT NULL,
  "user_id" varchar(100),
  "user_name" varchar(500),
  "is_correct" boolean NOT NULL,
  "points_earned" int NOT NULL,
  "response_date" timestamptz NOT NULL DEFAULT (CURRENT_TIMESTAMP),
  "created_at" timestamptz DEFAULT (CURRENT_TIMESTAMP)
);

CREATE TABLE "quiz_attempt" (
  "id" BIGSERIAL PRIMARY KEY,
  "quiz_id" bigint,
  "user_id" varchar(100),
  "user_name" varchar(500),
  "total_points" int NOT NULL DEFAULT 0,
  "total_correct_answers" int NOT NULL DEFAULT 0,
  "total_questions" int NOT NULL,
  "start_time" timestamptz NOT NULL,
  "end_time" timestamptz,
  "is_completed" boolean DEFAULT false,
  "created_at" timestamptz DEFAULT (CURRENT_TIMESTAMP)
);

CREATE TABLE "quiz_type" (
  "id" BIGSERIAL PRIMARY KEY,
  "type_name" varchar(100) NOT NULL,
  "description" text,
  "is_active" boolean DEFAULT true,
  "created_at" timestamptz DEFAULT (CURRENT_TIMESTAMP),
  "updated_at" timestamptz
);

CREATE TABLE "question_type" (
  "id" BIGSERIAL PRIMARY KEY,
  "type_name" varchar(100) NOT NULL,
  "description" text,
  "is_active" boolean DEFAULT true,
  "created_at" timestamptz DEFAULT (CURRENT_TIMESTAMP),
  "updated_at" timestamptz
);

CREATE INDEX ON "quiz" ("quiz_start_date", "quiz_end_date");

CREATE INDEX ON "quiz" ("is_active");

CREATE INDEX ON "quiz" ("station_details", "language_details");

CREATE INDEX ON "quiz_question" ("quiz_id", "question_order");

CREATE INDEX ON "quiz_question" ("quiz_id", "is_active");

CREATE INDEX ON "quiz_response" ("quiz_id", "user_id");

CREATE INDEX ON "quiz_response" ("question_id", "user_id");

CREATE INDEX ON "quiz_response" ("user_id", "response_date");

CREATE INDEX ON "quiz_attempt" ("quiz_id", "user_id");

CREATE INDEX ON "quiz_attempt" ("user_id", "created_at");

ALTER TABLE "quiz_question" ADD FOREIGN KEY ("quiz_id") REFERENCES "quiz" ("id");

ALTER TABLE "quiz_response" ADD FOREIGN KEY ("quiz_id") REFERENCES "quiz" ("id");

ALTER TABLE "quiz_response" ADD FOREIGN KEY ("question_id") REFERENCES "quiz_question" ("id");

ALTER TABLE "quiz_attempt" ADD FOREIGN KEY ("quiz_id") REFERENCES "quiz" ("id");
