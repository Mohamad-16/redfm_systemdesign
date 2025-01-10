-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2025-01-09T16:37:53.948Z

CREATE SCHEMA "userpreference";

CREATE TABLE "userpreference"."favorite" (
  "subscriber_id" bigint NOT NULL,
  "content_type" varchar(50) NOT NULL,
  "content_id" bigint NOT NULL,
  "created_at" timestamp NOT NULL DEFAULT (now()),
  PRIMARY KEY ("subscriber_id", "content_type", "content_id")
);

CREATE TABLE "userpreference"."watch_history" (
  "id" bigserial PRIMARY KEY,
  "subscriber_id" bigint NOT NULL,
  "content_type" varchar(50) NOT NULL,
  "content_id" bigint NOT NULL,
  "watch_duration" int NOT NULL DEFAULT 0,
  "last_watched_at" timestamp NOT NULL DEFAULT (now()),
  "created_at" timestamp NOT NULL DEFAULT (now()),
  "updated_at" timestamp NOT NULL DEFAULT (now()),
  "is_deleted" boolean NOT NULL DEFAULT false
);

CREATE TABLE "userpreference"."like" (
  "id" bigserial PRIMARY KEY,
  "subscriber_id" bigint NOT NULL,
  "content_type" varchar(50) NOT NULL,
  "content_id" bigint NOT NULL,
  "created_at" timestamp NOT NULL DEFAULT (now()),
  "is_deleted" boolean NOT NULL DEFAULT false
);

CREATE TABLE "userpreference"."comment" (
  "id" bigserial PRIMARY KEY,
  "subscriber_id" bigint NOT NULL,
  "content_type" varchar(50) NOT NULL,
  "content_id" bigint NOT NULL,
  "comment_text" text NOT NULL,
  "parent_comment_id" bigint,
  "created_at" timestamp NOT NULL DEFAULT (now()),
  "updated_at" timestamp NOT NULL DEFAULT (now()),
  "is_deleted" boolean NOT NULL DEFAULT false
);

CREATE INDEX ON "userpreference"."favorite" ("content_type");

CREATE INDEX ON "userpreference"."favorite" ("content_id");

CREATE INDEX ON "userpreference"."watch_history" ("subscriber_id", "content_type", "content_id");

CREATE INDEX ON "userpreference"."watch_history" ("last_watched_at");

CREATE UNIQUE INDEX ON "userpreference"."like" ("subscriber_id", "content_type", "content_id");

CREATE INDEX ON "userpreference"."comment" ("content_type", "content_id");

CREATE INDEX ON "userpreference"."comment" ("parent_comment_id");

COMMENT ON COLUMN "userpreference"."favorite"."subscriber_id" IS 'Reference to subscriber';

COMMENT ON COLUMN "userpreference"."favorite"."content_type" IS 'Type of content (audio, video, episode, show)';

COMMENT ON COLUMN "userpreference"."favorite"."content_id" IS 'ID of the content';

COMMENT ON COLUMN "userpreference"."watch_history"."watch_duration" IS 'Duration watched in seconds';

COMMENT ON COLUMN "userpreference"."comment"."parent_comment_id" IS 'For reply comments';
