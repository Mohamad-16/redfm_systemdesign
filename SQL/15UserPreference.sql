-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-21T09:51:00.308Z

CREATE SCHEMA "userpreference";

CREATE TABLE "userpreference"."favorites" (
  "id" bigserial PRIMARY KEY,
  "subscriber_id" bigint NOT NULL,
  "content_type" varchar(50) NOT NULL,
  "content_id" bigint NOT NULL,
  "created_at" timestamp NOT NULL DEFAULT (now()),
  "created_by" bigint NOT NULL,
  "updated_at" timestamp NOT NULL DEFAULT (now()),
  "updated_by" bigint NOT NULL,
  "is_deleted" boolean NOT NULL DEFAULT false,
  "deleted_at" timestamp,
  "deleted_by" bigint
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

CREATE TABLE "userpreference"."likes" (
  "id" bigserial PRIMARY KEY,
  "subscriber_id" bigint NOT NULL,
  "content_type" varchar(50) NOT NULL,
  "content_id" bigint NOT NULL,
  "created_at" timestamp NOT NULL DEFAULT (now()),
  "is_deleted" boolean NOT NULL DEFAULT false
);

CREATE TABLE "userpreference"."comments" (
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

CREATE UNIQUE INDEX ON "userpreference"."favorites" ("subscriber_id", "content_type", "content_id");

CREATE INDEX ON "userpreference"."favorites" ("content_type");

CREATE INDEX ON "userpreference"."favorites" ("content_id");

CREATE INDEX ON "userpreference"."watch_history" ("subscriber_id", "content_type", "content_id");

CREATE INDEX ON "userpreference"."watch_history" ("last_watched_at");

CREATE UNIQUE INDEX ON "userpreference"."likes" ("subscriber_id", "content_type", "content_id");

CREATE INDEX ON "userpreference"."comments" ("content_type", "content_id");

CREATE INDEX ON "userpreference"."comments" ("parent_comment_id");

COMMENT ON COLUMN "userpreference"."favorites"."subscriber_id" IS 'Reference to subscriber';

COMMENT ON COLUMN "userpreference"."favorites"."content_type" IS 'Type of content (audio, video, episode, show)';

COMMENT ON COLUMN "userpreference"."favorites"."content_id" IS 'ID of the content';

COMMENT ON COLUMN "userpreference"."watch_history"."watch_duration" IS 'Duration watched in seconds';

COMMENT ON COLUMN "userpreference"."comments"."parent_comment_id" IS 'For reply comments';
