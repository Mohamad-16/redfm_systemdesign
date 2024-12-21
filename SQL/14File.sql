-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-21T05:57:36.222Z

CREATE TABLE "files" (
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

CREATE TABLE "file_usage_tracking" (
  "id" uuid PRIMARY KEY DEFAULT (uuid_generate_v4()),
  "file_id" uuid,
  "accessed_at" timestamp NOT NULL DEFAULT (now()),
  "accessed_by" bigint,
  "ip_address" varchar,
  "user_agent" varchar
);

CREATE INDEX ON "files" ("file_type");

CREATE INDEX ON "files" ("entity_id");

CREATE INDEX ON "files" ("status");

CREATE INDEX ON "files" ("created_at");

CREATE INDEX ON "file_usage_tracking" ("file_id");

CREATE INDEX ON "file_usage_tracking" ("accessed_at");

COMMENT ON COLUMN "files"."file_name" IS 'Original name of the file';

COMMENT ON COLUMN "files"."file_url" IS 'URL or path to access the file';

COMMENT ON COLUMN "files"."file_type" IS 'Type of file (RJ_PHOTO, STATION_LOGO, SHOW_THUMBNAIL, EVENT_BANNER, GENERAL)';

COMMENT ON COLUMN "files"."mime_type" IS 'MIME type of the file';

COMMENT ON COLUMN "files"."size" IS 'Size in bytes';

COMMENT ON COLUMN "files"."storage_type" IS 'AWS_S3 or LOCAL_STORAGE';

COMMENT ON COLUMN "files"."entity_id" IS 'ID of related entity (RJ, Station, etc.)';

COMMENT ON COLUMN "files"."metadata" IS 'Additional metadata like title, description, tags';

COMMENT ON COLUMN "files"."status" IS 'ACTIVE or DELETED';

ALTER TABLE "file_usage_tracking" ADD FOREIGN KEY ("file_id") REFERENCES "files" ("id");
