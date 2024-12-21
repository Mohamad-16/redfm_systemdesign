-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-21T09:50:58.235Z

CREATE SCHEMA "file";

CREATE TABLE "file"."files" (
  "id" uuid PRIMARY KEY DEFAULT (uuid_generate_v4()),
  "file_name" varchar NOT NULL,
  "file_url" varchar NOT NULL,
  "file_type" varchar NOT NULL,
  "mime_type" varchar NOT NULL,
  "size" bigint NOT NULL,
  "storage_type" varchar NOT NULL,
  "entity_id" uuid NOT NULL,
  "metadata" jsonb,
  "status" varchar NOT NULL DEFAULT 'ACTIVE',
  "created_at" timestamp NOT NULL DEFAULT (now()),
  "updated_at" timestamp NOT NULL DEFAULT (now()),
  "created_by" bigint,
  "updated_by" bigint
);

CREATE TABLE "file"."file_usage_tracking" (
  "id" uuid PRIMARY KEY DEFAULT (uuid_generate_v4()),
  "file_id" uuid,
  "accessed_at" timestamp NOT NULL DEFAULT (now()),
  "accessed_by" bigint,
  "ip_address" varchar,
  "user_agent" varchar
);

CREATE INDEX ON "file"."files" ("file_type");

CREATE INDEX ON "file"."files" ("entity_id");

CREATE INDEX ON "file"."files" ("status");

CREATE INDEX ON "file"."files" ("created_at");

CREATE INDEX ON "file"."file_usage_tracking" ("file_id");

CREATE INDEX ON "file"."file_usage_tracking" ("accessed_at");

COMMENT ON COLUMN "file"."files"."file_name" IS 'Original name of the file';

COMMENT ON COLUMN "file"."files"."file_url" IS 'URL or path to access the file';

COMMENT ON COLUMN "file"."files"."file_type" IS 'Type of file (RJ_PHOTO, STATION_LOGO, SHOW_THUMBNAIL, EVENT_BANNER, GENERAL)';

COMMENT ON COLUMN "file"."files"."mime_type" IS 'MIME type of the file';

COMMENT ON COLUMN "file"."files"."size" IS 'Size in bytes';

COMMENT ON COLUMN "file"."files"."storage_type" IS 'AWS_S3 or LOCAL_STORAGE';

COMMENT ON COLUMN "file"."files"."entity_id" IS 'ID of related entity (RJ, Station, etc.)';

COMMENT ON COLUMN "file"."files"."metadata" IS 'Additional metadata like title, description, tags';

COMMENT ON COLUMN "file"."files"."status" IS 'ACTIVE or DELETED';

ALTER TABLE "file"."file_usage_tracking" ADD FOREIGN KEY ("file_id") REFERENCES "file"."files" ("id");
