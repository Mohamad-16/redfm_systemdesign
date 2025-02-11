/* SQL/01Station.sql */

BEGIN;

-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2025-02-06T08:13:15.049Z

CREATE SCHEMA "station";

CREATE TABLE "station"."station" (
  "id" BIGSERIAL PRIMARY KEY,
  "name" varchar(500),
  "frequency" varchar(10),
  "tagline" varchar(1000),
  "logo_url" text,
  "logo_footer_url" text,
  "thumbnail_logo_url" text,
  "phone_number" varchar(30),
  "whatsapp_number" varchar(30),
  "is_active" boolean,
  "geo_coordinates" JSONB,
  "rj_details" JSONB,
  "language_details" JSONB,
  "show_details" JSONB,
  "country_detail" JSONB,
  "state_detail" JSONB,
  "city_detail" JSONB,
  "address" varchar(2000),
  "address_landmark" varchar(1000),
  "pin" varchar(20),
  "social_media_link" JSONB,
  "seo_description" text,
  "seo_keywords" text,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now()),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (now()),
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" timestamptz
);

CREATE TABLE "station"."station_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (now()),
  "changes" JSONB
);

CREATE TABLE "station"."user_station_role_map" (
  "id" bigserial PRIMARY KEY,
  "user_id" bigint,
  "station_id" bigint,
  "role_id" bigint,
  "is_active" boolean DEFAULT true,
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

CREATE TABLE "station"."role" (
  "id" BIGSERIAL PRIMARY KEY,
  "role_name" varchar(100) UNIQUE NOT NULL,
  "description" varchar(1000),
  "is_active" boolean DEFAULT true,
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

CREATE TABLE "station"."role_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (now()),
  "changes" JSONB
);

CREATE TABLE "station"."permission_group" (
  "id" BIGSERIAL PRIMARY KEY,
  "group_name" varchar(100) NOT NULL,
  "display_order" int NOT NULL,
  "is_active" boolean DEFAULT true
);

CREATE TABLE "station"."permission" (
  "id" BIGSERIAL PRIMARY KEY,
  "group_id" bigint,
  "permission_id" varchar(100) UNIQUE NOT NULL,
  "display_name" varchar(100) NOT NULL,
  "description" varchar(1000),
  "display_order" int NOT NULL,
  "is_active" boolean DEFAULT true
);

CREATE TABLE "station"."role_permission" (
  "id" BIGSERIAL PRIMARY KEY,
  "role_id" bigint,
  "permission_id" bigint,
  "is_active" boolean DEFAULT true
);

CREATE TABLE "station"."group_tag" (
  "id" BIGSERIAL PRIMARY KEY,
  "name" varchar(250) NOT NULL,
  "is_active" boolean NOT NULL DEFAULT false,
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

CREATE TABLE "station"."station_group_tag_map" (
  "id" BIGSERIAL PRIMARY KEY,
  "station_id" bigint,
  "group_tag_id" bigint,
  "is_active" boolean DEFAULT true,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now())
);

COMMENT ON COLUMN "station"."station"."is_active" IS 'Whether the station is active or not';

ALTER TABLE "station"."station_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "station"."station" ("id");

ALTER TABLE "station"."user_station_role_map" ADD FOREIGN KEY ("station_id") REFERENCES "station"."station" ("id");

ALTER TABLE "station"."user_station_role_map" ADD FOREIGN KEY ("role_id") REFERENCES "station"."role" ("id");

ALTER TABLE "station"."role_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "station"."role" ("id");

ALTER TABLE "station"."permission" ADD FOREIGN KEY ("group_id") REFERENCES "station"."permission_group" ("id");

ALTER TABLE "station"."role_permission" ADD FOREIGN KEY ("role_id") REFERENCES "station"."role" ("id");

ALTER TABLE "station"."role_permission" ADD FOREIGN KEY ("permission_id") REFERENCES "station"."permission" ("id");

ALTER TABLE "station"."station_group_tag_map" ADD FOREIGN KEY ("station_id") REFERENCES "station"."station" ("id");

ALTER TABLE "station"."station_group_tag_map" ADD FOREIGN KEY ("group_tag_id") REFERENCES "station"."group_tag" ("id");


COMMIT;

/* SQL/01Station-Post.sql */

BEGIN;

-- Insert default roles
INSERT INTO station.role (role_name, description) VALUES
('Creator', 'Can publish all content types'),
('Publisher', 'Can add and edit all content types'),
('Analyst', 'Read-only access to all data');

-- Insert permission groups
INSERT INTO station.permission_group (group_name, display_order) VALUES
('RJs',1), -- RJs - view,add, publish
('Audio Content', 2),-- Audio - view,add, publish
('Video Content', 3),-- Video - view,add, publish
('Banners', 4),-- Banners - view,add, publish
('Events', 5),-- Events - view,add, publish
('Polls', 6),-- Polls - view,add, publish
('Talent Hunt', 7),-- Talent Hunt - view,add, publish
('RedLines', 8),-- RedLines - view,add, publish
('Shows', 9),-- Shows - view,add, publish
('Live Chat', 10),-- Live Chat - view,add, publish

('Contact Us', 11),-- Contact Us - view
('Career', 12),-- Career - view
('Let''s Collab', 13),-- Let''s Collab - view
('Studio Visit', 14);-- Studio Visit - view;

-- Insert permissions
INSERT INTO station.permission (group_id, permission_id, display_name, description, display_order) VALUES
-- RJ permissions
((SELECT id FROM station.permission_group WHERE group_name = 'RJs'), 
 'rj.view', 'View RJs', 'Can view RJ content', 0),
((SELECT id FROM station.permission_group WHERE group_name = 'RJs'), 
 'rj.add', 'Add/Edit RJs', 'Can add new RJs and edit existing ones', 1),
((SELECT id FROM station.permission_group WHERE group_name = 'RJs'), 
 'rj.publish', 'Publish RJs', 'Can publish or unpublish RJs', 2),

-- Audio permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Audio Content'), 
 'audio.view', 'View Audio', 'Can view audio content', 0),
((SELECT id FROM station.permission_group WHERE group_name = 'Audio Content'), 
 'audio.add', 'Add/Edit Audio', 'Can add new audio content and edit existing ones', 1),
((SELECT id FROM station.permission_group WHERE group_name = 'Audio Content'), 
 'audio.publish', 'Publish Audio', 'Can publish or unpublish audio content', 2),

-- Video permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Video Content'), 
 'video.view', 'View Video', 'Can view video content', 0),
((SELECT id FROM station.permission_group WHERE group_name = 'Video Content'), 
 'video.add', 'Add/Edit Video', 'Can add new video content and edit existing ones', 1),
((SELECT id FROM station.permission_group WHERE group_name = 'Video Content'), 
 'video.publish', 'Publish Video', 'Can publish or unpublish video content', 2),

-- Banner permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Banners'), 
 'banner.view', 'View Banners', 'Can view banner content', 0),
((SELECT id FROM station.permission_group WHERE group_name = 'Banners'), 
 'banner.add', 'Add/Edit Banners', 'Can add new banners and edit existing ones', 1),
((SELECT id FROM station.permission_group WHERE group_name = 'Banners'), 
 'banner.publish', 'Publish Banners', 'Can publish or unpublish banners', 2),

-- Event permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Events'), 
 'event.view', 'View Events', 'Can view event content', 0),
((SELECT id FROM station.permission_group WHERE group_name = 'Events'), 
 'event.add', 'Add/Edit Events', 'Can add new events and edit existing ones', 1),
((SELECT id FROM station.permission_group WHERE group_name = 'Events'), 
 'event.publish', 'Publish Events', 'Can publish or unpublish events', 2),

-- Poll permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Polls'), 
 'poll.view', 'View Polls', 'Can view poll content', 0),
((SELECT id FROM station.permission_group WHERE group_name = 'Polls'), 
 'poll.add', 'Add/Edit Polls', 'Can add new polls and edit existing ones', 1),
((SELECT id FROM station.permission_group WHERE group_name = 'Polls'), 
 'poll.publish', 'Publish Polls', 'Can publish or unpublish polls', 2),

-- Talent Hunt permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Talent Hunt'), 
 'talent_hunt.view', 'View Talent Hunts', 'Can view talent hunt content', 0),
((SELECT id FROM station.permission_group WHERE group_name = 'Talent Hunt'), 
 'talent_hunt.add', 'Add/Edit Talent Hunts', 'Can add new talent hunts and edit existing ones', 1),
((SELECT id FROM station.permission_group WHERE group_name = 'Talent Hunt'), 
 'talent_hunt.publish', 'Publish Talent Hunts', 'Can publish or unpublish talent hunts', 2),

-- RedLines permissions
((SELECT id FROM station.permission_group WHERE group_name = 'RedLines'), 
 'redlines.view', 'View RedLines', 'Can view redlines', 0),
((SELECT id FROM station.permission_group WHERE group_name = 'RedLines'), 
 'redlines.add', 'Add/Edit RedLines', 'Can add new redlines and edit existing ones', 1),
((SELECT id FROM station.permission_group WHERE group_name = 'RedLines'), 
 'redlines.publish', 'Publish RedLines', 'Can publish or unpublish redlines', 2),

-- Show permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Shows'), 
 'show.view', 'View Shows', 'Can view show content', 0),
((SELECT id FROM station.permission_group WHERE group_name = 'Shows'), 
 'show.add', 'Add/Edit Shows', 'Can add new shows and edit existing ones', 1),
((SELECT id FROM station.permission_group WHERE group_name = 'Shows'), 
 'show.publish', 'Publish Shows', 'Can publish or unpublish shows', 2),

-- Live Chat permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Live Chat'), 
 'live_chat.view', 'View Live Chats', 'Can view live chat content', 0),
((SELECT id FROM station.permission_group WHERE group_name = 'Live Chat'), 
 'live_chat.add', 'Add/Edit Live Chats', 'Can add new live chats and edit existing ones', 1),
((SELECT id FROM station.permission_group WHERE group_name = 'Live Chat'), 
 'live_chat.publish', 'Publish Live Chats', 'Can publish or unpublish live chats', 2),

-- Contact Us permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Contact Us'), 
 'contact_us.view', 'View Contact Us', 'Can view contact us content', 0),

-- Career permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Career'), 
 'career.view', 'View Career', 'Can view career content', 0),

-- Let's Collab permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Let''s Collab'), 
 'lets_collab.view', 'View Let''s Collab', 'Can view Let''s Collab content', 0),

-- Studio Visit permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Studio Visit'), 
 'studio_visit.view', 'View Studio Visit', 'Can view studio visit content', 0);

-- Insert default role permissions for Publisher (publish permissions)
INSERT INTO station.role_permission (role_id, permission_id)
SELECT r.id, p.id
FROM station.role r
CROSS JOIN station.permission p
WHERE r.role_name = 'Publisher'
AND p.permission_id LIKE '%.publish';

-- Insert default role permissions for Creator (add permissions)
INSERT INTO station.role_permission (role_id, permission_id)
SELECT r.id, p.id
FROM station.role r
CROSS JOIN station.permission p
WHERE r.role_name = 'Creator'
AND p.permission_id LIKE '%.add';

COMMIT;

/* SQL/02Show.sql */

BEGIN;

-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2025-01-25T12:24:06.750Z

CREATE SCHEMA "show";

CREATE TABLE "show"."show" (
  "id" BIGSERIAL PRIMARY KEY,
  "name" varchar(1000) NOT NULL,
  "description" text,
  "timings" JSONB,
  "thumbnail_image_url" text,
  "rj_details" JSONB,
  "station_details" JSONB,
  "language_details" JSONB,
  "genre_details" JSONB,
  "is_station_wise" boolean DEFAULT false,
  "station_wise_details" JSONB,
  "status" varchar(20) DEFAULT 'Draft',
  "is_live" boolean DEFAULT false,
  "meta_keywords" text,
  "meta_description" text,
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

CREATE TABLE "show"."show_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (now()),
  "changes" JSONB
);

CREATE TABLE "show"."live_chat" (
  "id" BIGSERIAL PRIMARY KEY,
  "title" varchar(1000) NOT NULL,
  "description" text,
  "show_id" bigint,
  "meeting_link" text NOT NULL,
  "start_time" timestamptz NOT NULL,
  "end_time" timestamptz NOT NULL,
  "status" varchar(20) DEFAULT 'Draft',
  "is_live" boolean DEFAULT false,
  "station_details" JSONB,
  "rj_details" JSONB,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now()),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz,
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" timestamptz,
  "is_deleted" boolean DEFAULT false
);

CREATE TABLE "show"."live_chat_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (now()),
  "changes" JSONB
);

COMMENT ON COLUMN "show"."show"."station_wise_details" IS 'Object of {  stationId: { title, description } }';

COMMENT ON COLUMN "show"."show"."status" IS 'For specifying "Draft", "Active"';

COMMENT ON COLUMN "show"."live_chat"."show_id" IS 'Optional reference to associated show';

COMMENT ON COLUMN "show"."live_chat"."status" IS 'For specifying "Draft", "Live", "Cancelled"';

ALTER TABLE "show"."show_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "show"."show" ("id");

ALTER TABLE "show"."live_chat" ADD FOREIGN KEY ("show_id") REFERENCES "show"."show" ("id");

ALTER TABLE "show"."live_chat_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "show"."live_chat" ("id");


COMMIT;

/* SQL/03Customer.sql */

BEGIN;

-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2025-01-25T12:24:11.415Z

CREATE SCHEMA "customer";

CREATE TABLE "customer"."subscriber" (
  "id" BIGSERIAL PRIMARY KEY,
  "name" varchar(500) NOT NULL,
  "email" varchar(500) UNIQUE NOT NULL,
  "password_hash" varchar(500),
  "sso_provider" varchar(100),
  "sso_user_id" varchar(500),
  "sso_access_token" varchar(500),
  "sso_id_token" varchar(500),
  "sso_refresh_token" varchar(500),
  "last_login_device" text,
  "last_login_at" timestamptz,
  "last_login_ip" varchar(100),
  "password_reset_url" text,
  "password_reset_token" varchar(1000),
  "password_reset_expiration" timestamptz,
  "is_email_verified" boolean DEFAULT false,
  "email_verification_url" text,
  "email_verified_at" timestamptz,
  "geo_coordinates" JSONB,
  "station_detail" JSONB,
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_at" timestamptz DEFAULT (now()),
  "updated_at" timestamptz
);

CREATE TABLE "customer"."session" (
  "id" BIGSERIAL PRIMARY KEY,
  "subscriber_id" bigint,
  "refresh_token" varchar(500) NOT NULL,
  "expires_at" timestamptz NOT NULL,
  "created_at" timestamptz DEFAULT (now())
);

CREATE TABLE "customer"."customer_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (now()),
  "changes" JSONB
);

CREATE TABLE "customer"."request_submissions" (
  "id" BIGSERIAL PRIMARY KEY,
  "subscriber_id" bigint,
  "request_type" varchar(50) NOT NULL,
  "name" varchar(500) NOT NULL,
  "email" varchar(500),
  "contact_number" varchar(50) NOT NULL,
  "city" varchar(100),
  "state" varchar(100),
  "pin_code" varchar(20),
  "station_detail" JSONB,
  "rj_detail" JSONB,
  "reason" text,
  "job_category" varchar(100),
  "work_experience" varchar(100),
  "brief_profile" text,
  "file_url" text,
  "created_at" timestamptz DEFAULT (now()),
  "status" varchar(20) NOT NULL DEFAULT 'Pending',
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "updated_by" bigint,
  "updated_at" timestamptz,
  "deleted_by" bigint,
  "deleted_at" timestamptz
);

COMMENT ON COLUMN "customer"."subscriber"."sso_provider" IS 'SSO provider name (e.g., Google, Facebook,X(Twitter))';

COMMENT ON COLUMN "customer"."request_submissions"."request_type" IS 'enum: lets_collab, studio_visit, careers, contact_us';

COMMENT ON COLUMN "customer"."request_submissions"."status" IS 'enum: Pending, In Progress, Completed';

ALTER TABLE "customer"."session" ADD FOREIGN KEY ("subscriber_id") REFERENCES "customer"."subscriber" ("id");

ALTER TABLE "customer"."request_submissions" ADD FOREIGN KEY ("subscriber_id") REFERENCES "customer"."subscriber" ("id") ON DELETE SET NULL ON UPDATE NO ACTION;


COMMIT;

/* SQL/04CMSUser.sql */

BEGIN;

-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-25T04:50:00.173Z

CREATE SCHEMA "cms";

CREATE TABLE "cms"."cms_user" (
  "id" BIGSERIAL PRIMARY KEY,
  "name" varchar(500) NOT NULL,
  "contact_number" varchar(500),
  "email" varchar(500) UNIQUE NOT NULL,
  "otp" varchar(500),
  "password_hash" varchar(500),
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "is_admin" boolean DEFAULT false,
  "is_super_admin" boolean DEFAULT false,
  "last_login_device" text,
  "last_login_at" timestamptz,
  "last_login_ip" varchar(100),
  "last_login_geo_coordinates" JSONB,
  "mapped_cities_details" JSONB,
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

CREATE TABLE "cms"."cms_user_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (now()),
  "changes" JSONB
);

CREATE TABLE "cms"."session" (
  "id" BIGSERIAL PRIMARY KEY,
  "user_id" bigint,
  "expires_at" timestamptz NOT NULL,
  "created_at" timestamptz DEFAULT (now())
);

CREATE TABLE "cms"."session_history" (
  "id" BIGSERIAL PRIMARY KEY,
  "user_id" bigint,
  "expires_at" timestamptz NOT NULL,
  "created_at" timestamptz DEFAULT (now())
);

ALTER TABLE "cms"."cms_user_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "cms"."cms_user" ("id");

ALTER TABLE "cms"."session" ADD FOREIGN KEY ("user_id") REFERENCES "cms"."cms_user" ("id");

ALTER TABLE "cms"."session_history" ADD FOREIGN KEY ("user_id") REFERENCES "cms"."cms_user" ("id");


COMMIT;

/* SQL/05Master.sql */

BEGIN;

-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2025-02-06T06:03:44.340Z

CREATE SCHEMA "master";

CREATE TABLE "master"."country" (
  "id" BIGSERIAL PRIMARY KEY,
  "country_code" varchar(5),
  "country_name" varchar(100) NOT NULL,
  "mobile_number_prefix" varchar(5),
  "is_active" boolean DEFAULT true
);

CREATE TABLE "master"."state" (
  "id" BIGSERIAL PRIMARY KEY,
  "state_name" varchar(250) NOT NULL,
  "country_id" bigint,
  "is_active" boolean DEFAULT true
);

CREATE TABLE "master"."city" (
  "id" BIGSERIAL PRIMARY KEY,
  "city_name" varchar(250) NOT NULL,
  "state_id" bigint,
  "country_id" bigint,
  "is_active" boolean DEFAULT true
);

CREATE TABLE "master"."platform" (
  "id" BIGSERIAL PRIMARY KEY,
  "platform_name" varchar(500) NOT NULL,
  "platform_type" varchar(500),
  "platform_url" text,
  "icon_url" text,
  "is_active" boolean DEFAULT true
);

CREATE TABLE "master"."language" (
  "id" BIGSERIAL PRIMARY KEY,
  "language_name" varchar(250) NOT NULL,
  "language_code" varchar(5),
  "native_name" varchar(250),
  "is_active" boolean DEFAULT true
);

CREATE TABLE "master"."banner" (
  "id" BIGSERIAL PRIMARY KEY,
  "title" varchar(1000) NOT NULL,
  "description" text,
  "media_url" text NOT NULL,
  "mobile_image_url" text,
  "media_type" varchar(500),
  "banner_page_id" bigint,
  "weightage" int NOT NULL,
  "station_details" JSONB NOT NULL,
  "redirect_url" text,
  "status" varchar(20) DEFAULT 'Draft',
  "is_live" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now()),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz
);

CREATE TABLE "master"."banner_page" (
  "id" BIGSERIAL PRIMARY KEY,
  "page_name" varchar(1000) NOT NULL,
  "is_active" boolean DEFAULT true
);

CREATE TABLE "master"."event_category" (
  "id" BIGSERIAL PRIMARY KEY,
  "category_name" varchar(1000) NOT NULL,
  "category_description" text,
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now())
);

CREATE TABLE "master"."talent_hunt_category" (
  "id" BIGSERIAL PRIMARY KEY,
  "category_name" varchar(1000) NOT NULL,
  "category_description" text,
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now())
);

CREATE TABLE "master"."config" (
  "default_station_id" bigint,
  "international_default_station_id" bigint,
  "meta_description" text NOT NULL,
  "meta_keywords" text NOT NULL,
  "google_analytics_id" text,
  "google_tag_manager_script" text,
  "copyright_text" text,
  "updated_at" timestamptz
);

CREATE TABLE "master"."genre" (
  "id" BIGSERIAL PRIMARY KEY,
  "name" varchar(500) NOT NULL,
  "description" text,
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now()),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz
);

CREATE TABLE "master"."genre_ranking" (
  "id" BIGSERIAL PRIMARY KEY,
  "genre_id" bigint,
  "station_id" bigint,
  "subscriber_id" bigint,
  "rank" int NOT NULL,
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now()),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz
);

CREATE INDEX ON "master"."country" ("country_code");

COMMENT ON COLUMN "master"."banner"."weightage" IS 'Priority weightage (1-n). Higher weightage means higher priority';

COMMENT ON COLUMN "master"."banner"."station_details" IS 'Array of { uid, station_id, station_name }';

COMMENT ON COLUMN "master"."banner"."status" IS 'For specifying "Draft", "Active"';

ALTER TABLE "master"."state" ADD FOREIGN KEY ("country_id") REFERENCES "master"."country" ("id");

ALTER TABLE "master"."city" ADD FOREIGN KEY ("state_id") REFERENCES "master"."state" ("id");

ALTER TABLE "master"."city" ADD FOREIGN KEY ("country_id") REFERENCES "master"."country" ("id");

ALTER TABLE "master"."banner" ADD FOREIGN KEY ("banner_page_id") REFERENCES "master"."banner_page" ("id");

ALTER TABLE "master"."genre_ranking" ADD FOREIGN KEY ("genre_id") REFERENCES "master"."genre" ("id");


COMMIT;

/* SQL/05Master-Post.sql */

BEGIN;

-- Master data for India locations
-- Country
INSERT INTO
    master.country (
        country_code,
        country_name,
        mobile_number_prefix,
        is_active
    )
VALUES
    ('IN', 'India', '+91', true);

-- States and Union Territories
INSERT INTO
    master.state (id,state_name, country_id, is_active)
VALUES
    -- States
    (1,'Andhra Pradesh', 1, true),
    (2,'Arunachal Pradesh', 1, true),
    (3,'Assam', 1, true),
    (4,'Bihar', 1, true),
    (5,'Chhattisgarh', 1, true),
    (6,'Goa', 1, true),
    (7,'Gujarat', 1, true),
    (8,'Haryana', 1, true),
    (9,'Himachal Pradesh', 1, true),
    (10,'Jharkhand', 1, true),
    (11,'Karnataka', 1, true),
    (12,'Kerala', 1, true),
    (13,'Madhya Pradesh', 1, true),
    (14,'Maharashtra', 1, true),
    (15,'Manipur', 1, true),
    (16,'Meghalaya', 1, true),
    (17,'Mizoram', 1, true),
    (18,'Nagaland', 1, true),
    (19,'Odisha', 1, true),
    (20,'Punjab', 1, true),
    (21,'Rajasthan', 1, true),
    (22,'Sikkim', 1, true),
    (23,'Tamil Nadu', 1, true),
    (24,'Telangana', 1, true),
    (25,'Tripura', 1, true),
    (26,'Uttar Pradesh', 1, true),
    (27,'Uttarakhand', 1, true),
    (28,'West Bengal', 1, true),
    -- Union Territories
    (29,'Andaman and Nicobar Islands', 1, true),
    (30,'Chandigarh', 1, true),
    (31,'Dadra and Nagar Haveli and Daman and Diu', 1, true),
    (32,'Delhi', 1, true),
    (33,'Jammu and Kashmir', 1, true),
    (34,'Ladakh', 1, true),
    (35,'Lakshadweep', 1, true),
    (36,'Puducherry', 1, true);

-- Major Cities for each State/UT
INSERT INTO
    master.city (city_name, state_id, country_id, is_active)
VALUES
    -- Andhra Pradesh
    ('Visakhapatnam', 1, 1, true),
    ('Vijayawada', 1, 1, true),
    ('Guntur', 1, 1, true),
    ('Tirupati', 1, 1, true),
    ('Rajamundry', 1, 1, true),
    ('Nellore', 1, 1, true),
    -- Arunachal Pradesh
    ('Itanagar', 2, 1, true),
    ('Naharlagun', 2, 1, true),
    ('Pasighat', 2, 1, true),
    -- Assam
    ('Guwahati', 3, 1, true),
    ('Silchar', 3, 1, true),
    ('Dibrugarh', 3, 1, true),
    -- Bihar
    ('Patna', 4, 1, true),
    ('Gaya', 4, 1, true),
    ('Bhagalpur', 4, 1, true),
    -- Chhattisgarh
    ('Raipur', 5, 1, true),
    ('Bhilai', 5, 1, true),
    ('Bilaspur', 5, 1, true),
    -- Goa
    ('Panaji', 6, 1, true),
    ('Margao', 6, 1, true),
    ('Vasco da Gama', 6, 1, true),
    -- Gujarat
    ('Ahmedabad', 7, 1, true),
    ('Surat', 7, 1, true),
    ('Vadodara', 7, 1, true),
    ('Rajkot', 7, 1, true),
    -- Haryana
    ('Gurugram', 8, 1, true),
    ('Faridabad', 8, 1, true),
    ('Panipat', 8, 1, true),
    -- Himachal Pradesh
    ('Shimla', 9, 1, true),
    ('Manali', 9, 1, true),
    ('Dharamshala', 9, 1, true),
    -- Jharkhand
    ('Ranchi', 10, 1, true),
    ('Jamshedpur', 10, 1, true),
    ('Dhanbad', 10, 1, true),
    -- Karnataka
    ('Bengaluru', 11, 1, true),
    ('Mysuru', 11, 1, true),
    ('Hubli-Dharwad', 11, 1, true),
    ('Mangaluru', 11, 1, true),
    -- Kerala
    ('Thiruvananthapuram', 12, 1, true),
    ('Kochi', 12, 1, true),
    ('Kozhikode', 12, 1, true),
    ('Thrissur', 12, 1, true),
    ('Kannur', 12, 1, true),
    -- Madhya Pradesh
    ('Bhopal', 13, 1, true),
    ('Indore', 13, 1, true),
    ('Jabalpur', 13, 1, true),
    ('Gwalior', 13, 1, true),
    -- Maharashtra
    ('Mumbai', 14, 1, true),
    ('Pune', 14, 1, true),
    ('Nagpur', 14, 1, true),
    ('Nashik', 14, 1, true),
    ('Aurangabad', 14, 1, true),
    ('Dhule', 14, 1, true),
    ('Nanded', 14, 1, true),
    -- Manipur
    ('Imphal', 15, 1, true),
    ('Thoubal', 15, 1, true),
    ('Bishnupur', 15, 1, true),
    -- Meghalaya
    ('Shillong', 16, 1, true),
    ('Tura', 16, 1, true),
    ('Jowai', 16, 1, true),
    -- Mizoram
    ('Aizawl', 17, 1, true),
    ('Lunglei', 17, 1, true),
    ('Champhai', 17, 1, true),
    -- Nagaland
    ('Kohima', 18, 1, true),
    ('Dimapur', 18, 1, true),
    ('Mokokchung', 18, 1, true),
    -- Odisha
    ('Bhubaneswar', 19, 1, true),
    ('Cuttack', 19, 1, true),
    ('Rourkela', 19, 1, true),
    -- Punjab
    ('Chandigarh', 20, 1, true),
    ('Ludhiana', 20, 1, true),
    ('Amritsar', 20, 1, true),
    ('Jalandhar', 20, 1, true),
    -- Rajasthan
    ('Jaipur', 21, 1, true),
    ('Jodhpur', 21, 1, true),
    ('Udaipur', 21, 1, true),
    ('Kota', 21, 1, true),
    -- Sikkim
    ('Gangtok', 22, 1, true),
    ('Namchi', 22, 1, true),
    ('Gyalshing', 22, 1, true),
    -- Tamil Nadu
    ('Chennai', 23, 1, true),
    ('Coimbatore', 23, 1, true),
    ('Madurai', 23, 1, true),
    ('Salem', 23, 1, true),
    -- Telangana
    ('Hyderabad', 24, 1, true),
    ('Warangal', 24, 1, true),
    ('Nizamabad', 24, 1, true),
    -- Tripura
    ('Agartala', 25, 1, true),
    ('Udaipur', 25, 1, true),
    ('Dharmanagar', 25, 1, true),
    -- Uttar Pradesh
    ('Prayagraj (Allahabad)', 26, 1, true),
    ('Lucknow', 26, 1, true),
    ('Kanpur', 26, 1, true),
    ('Varanasi', 26, 1, true),
    ('Agra', 26, 1, true),
    ('Noida', 26, 1, true),
    -- Uttarakhand
    ('Dehradun', 27, 1, true),
    ('Haridwar', 27, 1, true),
    ('Rishikesh', 27, 1, true),
    -- West Bengal
    ('Kolkata', 28, 1, true),
    ('Howrah', 28, 1, true),
    ('Durgapur', 28, 1, true),
    ('Siliguri', 28, 1, true),
    ('Asansol', 28, 1, true),
    -- Andaman and Nicobar Islands
    ('Port Blair', 29, 1, true),
    ('Havelock Island', 29, 1, true),
    -- Chandigarh
    ('Chandigarh', 30, 1, true),
    -- Dadra and Nagar Haveli and Daman and Diu
    ('Daman', 31, 1, true),
    ('Silvassa', 31, 1, true),
    ('Diu', 31, 1, true),
    -- Delhi
    ('New Delhi', 32, 1, true),
    ('North Delhi', 32, 1, true),
    ('South Delhi', 32, 1, true),
    ('East Delhi', 32, 1, true),
    -- Jammu and Kashmir
    ('Srinagar', 33, 1, true),
    ('Jammu', 33, 1, true),
    ('Anantnag', 33, 1, true),
    -- Ladakh
    ('Leh', 34, 1, true),
    ('Kargil', 34, 1, true),
    -- Lakshadweep
    ('Kavaratti', 35, 1, true),
    ('Agatti', 35, 1, true),
    -- Puducherry
    ('Puducherry', 36, 1, true),
    ('Karaikal', 36, 1, true),
    ('Mahe', 36, 1, true);

-- Languages
-- Indian official languages
INSERT INTO
    master.language (
        language_name,
        language_code,
        native_name,
        is_active
    )
VALUES
    ('Hindi', 'hi', 'हिन्दी', true),
    ('English', 'en', 'English', true),
    ('Tamil', 'ta', 'தமிழ்', true),
    ('Bengali', 'bn', 'বাংলা', true),
    ('Telugu', 'te', 'తెలుగు', true),
    ('Marathi', 'mr', 'मराठी', true),
    ('Gujarati', 'gu', 'ગુજરાતી', true),
    ('Malayalam', 'ml', 'മലയാളം', true),
    ('Kannada', 'kn', 'ಕನ್ನಡ', true),
    ('Odia', 'or', 'ଓଡ଼ିଆ', true),
    ('Punjabi', 'pa', 'ਪੰਜਾਬੀ', true),
    ('Assamese', 'as', 'অসমীয়া', true),
    ('Maithili', 'mai', 'मैथिली', true),
    ('Urdu', 'ur', 'اردو', true),
    ('Santhali', 'sat', 'ᱥᱟᱱᱛᱟᱲᱤ', true),
    ('Kashmiri', 'ks', 'कॉशुर', true),
    ('Dogri', 'doi', 'डोगरी', true),
    ('Manipuri', 'mni', 'মণিপুরী', true),
    ('Nepali', 'ne', 'नेपाली', true),
    ('Sanskrit', 'sa', 'संस्कृत', true),
    ('Konkani', 'gom', 'गोमेली', true),
    ('Sindhi', 'sd', 'سنڌي', true);


-- Platforms
-- -- Social Media
Insert into master.platform (platform_name,platform_type,platform_url,icon_url,is_active) values ('Facebook','Social','https://www.facebook.com','https://www.facebook.com/favicon.ico',true);
Insert into master.platform (platform_name,platform_type,platform_url,icon_url,is_active) values ('X','Social','https://www.x.com','https://www.x.com/favicon.ico',true);
Insert into master.platform (platform_name,platform_type,platform_url,icon_url,is_active) values ('Instagram','Social','https://www.instagram.com','https://www.instagram.com/favicon.ico',true);
Insert into master.platform (platform_name,platform_type,platform_url,icon_url,is_active) values ('Youtube','Social','https://www.youtube.com','https://www.youtube.com/favicon.ico',true);

-- -- Streaming
Insert into master.platform (platform_name,platform_type,platform_url,icon_url,is_active) values ('Spotify','Streaming','https://www.spotify.com','https://www.spotify.com/favicon.ico',true);
Insert into master.platform (platform_name,platform_type,platform_url,icon_url,is_active) values ('Gaana','Streaming','https://www.gaana.com','https://www.gaana.com/favicon.ico',true);
Insert into master.platform (platform_name,platform_type,platform_url,icon_url,is_active) values ('JioSaavn','Streaming','https://www.jiosaavn.com','https://www.jiosaavn.com/favicon.ico',true);
Insert into master.platform (platform_name,platform_type,platform_url,icon_url,is_active) values ('Wynk','Streaming','https://www.wynk.com','https://www.wynk.com/favicon.ico',true);
Insert into master.platform (platform_name,platform_type,platform_url,icon_url,is_active) values ('Apple Podcasts','Streaming','https://www.apple.com/podcasts','https://www.apple.com/favicon.ico',true);

-- Events category
-- -- Music Festivals
-- -- Cultural Events
-- -- Literary Events
-- -- Food and Drink Festivals
-- -- Sports and Fitness Events
-- -- Virtual Events

Insert into master.event_category (category_name,category_description,is_active,created_by,created_by_name) values ('Music Festivals','Music Festivals',true,1,'Super Admin');
Insert into master.event_category (category_name,category_description,is_active,created_by,created_by_name) values ('Cultural Events','Cultural Events',true,1,'Super Admin');
Insert into master.event_category (category_name,category_description,is_active,created_by,created_by_name) values ('Literary Events','Literary Events',true,1,'Super Admin');
Insert into master.event_category (category_name,category_description,is_active,created_by,created_by_name) values ('Food and Drink Festivals','Food and Drink Festivals',true,1,'Super Admin');
Insert into master.event_category (category_name,category_description,is_active,created_by,created_by_name) values ('Sports and Fitness Events','Sports and Fitness Events',true,1,'Super Admin');
Insert into master.event_category (category_name,category_description,is_active,created_by,created_by_name) values ('Virtual Events','Virtual Events',true,1,'Super Admin');

-- Talent Hunt category
-- -- Singing
-- -- Dancing
-- -- Stand-up Comedy
-- -- Spoken Word
-- -- Unique Talents
-- -- Instrumental Music
-- -- Acting
-- -- Art and Craft

Insert into master.talent_hunt_category (category_name,category_description,is_active,created_by,created_by_name) values ('Singing','Singing',true,1,'Super Admin');
Insert into master.talent_hunt_category (category_name,category_description,is_active,created_by,created_by_name) values ('Dancing','Dancing',true,1,'Super Admin');
Insert into master.talent_hunt_category (category_name,category_description,is_active,created_by,created_by_name) values ('Stand-up Comedy','Stand-up Comedy',true,1,'Super Admin');
Insert into master.talent_hunt_category (category_name,category_description,is_active,created_by,created_by_name) values ('Spoken Word','Spoken Word',true,1,'Super Admin');
Insert into master.talent_hunt_category (category_name,category_description,is_active,created_by,created_by_name) values ('Unique Talents','Unique Talents',true,1,'Super Admin');
Insert into master.talent_hunt_category (category_name,category_description,is_active,created_by,created_by_name) values ('Instrumental Music','Instrumental Music',true,1,'Super Admin');
Insert into master.talent_hunt_category (category_name,category_description,is_active,created_by,created_by_name) values ('Acting','Acting',true,1,'Super Admin');
Insert into master.talent_hunt_category (category_name,category_description,is_active,created_by,created_by_name) values ('Art and Craft','Art and Craft',true,1,'Super Admin');

-- Banner Pages
INSERT INTO master.banner_page (page_name,is_active) VALUES
	 ('Audio',true),
	 ('Video',true),
	 ('Event',true),
	 ('Talent Hunt',true),
	 ('Redlines',true),
	 ('Home',true);



-- Genre
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Comedy','Comedy',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Action','Action',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Murder Mysteries','Murder Mysteries',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Drama','Drama',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Crime Stories','Crime Stories',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Sports','Sports',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Spirituality','Spirituality',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Horror','Horror',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Self-Improvement','Self-Improvement',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Music','Music',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Love Stories','Love Stories',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Lifestyle','Lifestyle',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Gaming','Gaming',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Regional Stories','Regional Stories',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Humor','Humor',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Pranks','Pranks',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Celebrity Interviews','Celebrity Interviews',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Event Promotions','Event Promotions',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Movie Reviews','Movie Reviews',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Behind-the-Scenes Content','Behind-the-Scenes Content',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Adventure Shows','Adventure Shows',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Inspiring Content','Inspiring Content',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Movies & OTT','Movies & OTT',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('News','News',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Information','Information',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Entertainment','Entertainment',true,1,'Super Admin');



-- CREATE TABLE "master"."genre_ranking" (
--   "id" BIGSERIAL PRIMARY KEY,
--   "genre_id" bigint,
--   "station_id" bigint,
--   "subscriber_id" bigint,
--   "rank" int NOT NULL,
--   "is_active" boolean DEFAULT true,
--   "is_deleted" boolean DEFAULT false,
--   "created_by" bigint,
--   "created_by_name" varchar(500),
--   "created_at" timestamptz DEFAULT (now()),
--   "updated_by" bigint,
--   "updated_by_name" varchar(500),
--   "updated_at" timestamptz
-- );

-- Station id 1 
-- stationId, genreId, genreName
-- 1   1	Comedy
-- 1   11	Love Stories
-- 1   2	Action
-- 1   4	Drama
-- 1   3	Murder Mysteries
-- 1   5	Crime Stories
-- 1   15	Humor
-- 1   16	Pranks
-- 1   6	Sports
-- 1   7	Spirituality
-- 1   8	Horror
-- 1   9	Self-Improvement
-- 1   10	Music
-- 1   12	Lifestyle
-- 1   13	Gaming
-- 1   14	Regional Stories
-- 1   17	Celebrity Interviews
-- 1   18	Event Promotions
-- 1   19	Movie Reviews
-- 1   20	Behind-the-Scenes Content
-- 1   21	Adventure Shows
-- 1   22	Inspiring Content
-- 1   23	Movies & OTT
-- 1   24	News
-- 1   25	Information
-- 1   26	Entertainment
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (1,1,null,1,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (11,1,null,2,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (2,1,null,3,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (4,1,null,4,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (3,1,null,5,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (5,1,null,6,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (15,1,null,7,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (16,1,null,8,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (6,1,null,9,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (7,1,null,10,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (8,1,null,11,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (9,1,null,12,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (10,1,null,13,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (12,1,null,14,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (13,1,null,15,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (14,1,null,16,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (17,1,null,17,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (18,1,null,18,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (19,1,null,19,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (20,1,null,20,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (21,1,null,21,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (22,1,null,22,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (23,1,null,23,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (24,1,null,24,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (25,1,null,25,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (26,1,null,26,true,1,'Super Admin');

-- Station id 2 
-- stationId, genreId, genreName
-- 2   3	Murder Mysteries
-- 2   5	Crime Stories
-- 2   2	Action
-- 2   4	Drama
-- 2   1	Comedy
-- 2   15	Humor
-- 2   16	Pranks
-- 2   11	Love Stories
-- 2   6	Sports
-- 2   7	Spirituality
-- 2   8	Horror
-- 2   9	Self-Improvement
-- 2   10	Music
-- 2   12	Lifestyle
-- 2   13	Gaming
-- 2   14	Regional Stories
-- 2   17	Celebrity Interviews
-- 2   18	Event Promotions
-- 2   19	Movie Reviews
-- 2   20	Behind-the-Scenes Content
-- 2   21	Adventure Shows
-- 2   22	Inspiring Content
-- 2   23	Movies & OTT
-- 2   24	News
-- 2   25	Information
-- 2   26	Entertainment

insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (3,2,null,1,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (5,2,null,2,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (2,2,null,3,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (4,2,null,4,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (1,2,null,5,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (15,2,null,6,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (16,2,null,7,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (11,2,null,8,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (6,2,null,9,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (7,2,null,10,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (8,2,null,11,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (9,2,null,12,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (10,2,null,13,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (12,2,null,14,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (13,2,null,15,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (14,2,null,16,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (17,2,null,17,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (18,2,null,18,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (19,2,null,19,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (20,2,null,20,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (21,2,null,21,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (22,2,null,22,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (23,2,null,23,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (24,2,null,24,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (25,2,null,25,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (26,2,null,26,true,1,'Super Admin');


COMMIT;

/* SQL/06Profile.sql */

BEGIN;

-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2025-01-25T12:24:24.930Z

CREATE SCHEMA "profile";

CREATE TABLE "profile"."profile" (
  "id" BIGSERIAL PRIMARY KEY,
  "profile_image_url" text,
  "profile_thumbnail_image_url" text,
  "profile_type" varchar(20),
  "name" varchar(500) NOT NULL,
  "station_details" JSONB,
  "language_details" JSONB,
  "show_details" JSONB,
  "contact_number" varchar(20),
  "email_address" varchar(500),
  "bio" text,
  "social_media_link" JSONB,
  "interests" JSONB,
  "gallery" JSONB,
  "videos" JSONB,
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

CREATE TABLE "profile"."profile_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (now()),
  "changes" JSONB
);

CREATE TABLE "profile"."interests" (
  "id" BIGSERIAL PRIMARY KEY,
  "keyword" varchar(1000) UNIQUE NOT NULL,
  "is_active" boolean DEFAULT true,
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

COMMENT ON COLUMN "profile"."profile"."status" IS 'For specifying "Draft", "Active"';

ALTER TABLE "profile"."profile_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "profile"."profile" ("id");


COMMIT;

/* SQL/07Event.sql */

BEGIN;

-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2025-01-20T14:03:54.296Z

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
  "seo_keywords_details" JSONB,
  "linked_events" JSONB,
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


COMMIT;

/* SQL/08Poll.sql */

BEGIN;

-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2025-01-25T12:24:33.996Z

CREATE SCHEMA "poll";

CREATE TABLE "poll"."poll" (
  "id" BIGSERIAL PRIMARY KEY,
  "title" varchar(1000) NOT NULL,
  "description" text,
  "question_text" varchar(1000),
  "thumbnail_image_url" text,
  "poll_start_date" timestamptz DEFAULT (now()),
  "poll_end_date" timestamptz,
  "station_details" JSONB,
  "language_details" JSONB,
  "options" JSONB NOT NULL,
  "topic_type_details" JSONB,
  "topic_url" text,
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

CREATE TABLE "poll"."poll_response" (
  "id" BIGSERIAL PRIMARY KEY,
  "poll_id" bigint,
  "option_id" bigint NOT NULL,
  "user_id" bigint,
  "user_name" varchar(500),
  "created_at" timestamptz DEFAULT (now())
);

CREATE INDEX ON "poll"."poll" ("poll_start_date", "poll_end_date");

CREATE INDEX ON "poll"."poll" ("is_live");

CREATE INDEX ON "poll"."poll" ("station_details", "language_details");

CREATE INDEX ON "poll"."poll_response" ("poll_id", "user_id");

CREATE INDEX ON "poll"."poll_response" ("user_id", "created_at");

COMMENT ON COLUMN "poll"."poll"."status" IS 'For specifying "Draft", "Active"';

ALTER TABLE "poll"."poll_response" ADD FOREIGN KEY ("poll_id") REFERENCES "poll"."poll" ("id");


COMMIT;

/* SQL/09Engagement.sql */

BEGIN;

-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-23T05:40:36.199Z

CREATE TABLE "engagement" (
  "id" BIGSERIAL PRIMARY KEY,
  "engagement_type" varchar(100),
  "engagement_title" varchar(1000),
  "engagement_desc" text,
  "engagement_content" text,
  "engagement_image_url" text,
  "engagement_video_url" text,
  "engagement_url" text,
  "engagement_current_like_count" int,
  "engagement_current_comment_count" int,
  "engagement_current_share_count" int,
  "country_details" JSONB,
  "state_details" JSONB,
  "city_details" JSONB,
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

CREATE TABLE "engagement_like" (
  "id" BIGSERIAL PRIMARY KEY,
  "engagement_id" bigint,
  "user_id" bigint,
  "user_name" varchar(500),
  "like_date" timestamptz DEFAULT (now())
);

CREATE TABLE "engagement_comment" (
  "id" BIGSERIAL PRIMARY KEY,
  "engagement_id" bigint,
  "user_id" bigint,
  "user_name" varchar(500),
  "parent_comment_id" bigint,
  "comment_text" text NOT NULL,
  "comment_date" timestamptz DEFAULT (now()),
  "is_active" boolean DEFAULT true,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" timestamptz
);

CREATE TABLE "engagement_share" (
  "id" BIGSERIAL PRIMARY KEY,
  "engagement_id" bigint,
  "user_id" bigint,
  "user_name" varchar(500),
  "share_date" timestamptz DEFAULT (now()),
  "shared_to" varchar(500)
);

ALTER TABLE "engagement_like" ADD FOREIGN KEY ("engagement_id") REFERENCES "engagement" ("id");

ALTER TABLE "engagement_comment" ADD FOREIGN KEY ("engagement_id") REFERENCES "engagement" ("id");

ALTER TABLE "engagement_share" ADD FOREIGN KEY ("engagement_id") REFERENCES "engagement" ("id");


COMMIT;

/* SQL/10Media.sql */

BEGIN;

-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2025-01-04T15:45:38.221Z

CREATE SCHEMA "media";

CREATE TABLE "media"."media" (
  "id" BIGSERIAL PRIMARY KEY,
  "title" varchar(1000) NOT NULL,
  "media_url" text,
  "media_type" varchar(100),
  "genre_details" JSONB,
  "station_details" JSONB,
  "language_details" JSONB,
  "artist_profile_details" JSONB,
  "rj_profile_details" JSONB,
  "published_at" timestamptz,
  "thumbnail_urls" text[],
  "duration" int,
  "description" text,
  "social_media_links" JSONB,
  "seo_keywords" text,
  "is_series" boolean DEFAULT false,
  "is_editor_choice" boolean DEFAULT false,
  "status" varchar(20) DEFAULT 'Draft',
  "is_live" boolean DEFAULT false,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "updated_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now()),
  "updated_by" bigint,
  "updated_at" timestamptz DEFAULT (now()),
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" timestamptz
);

CREATE TABLE "media"."media_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz,
  "changes" JSONB
);

CREATE TABLE "media"."episode" (
  "id" BIGSERIAL PRIMARY KEY,
  "media_id" bigint,
  "title" varchar(1000) NOT NULL,
  "episode_url" text,
  "episode_number" int NOT NULL,
  "sequence_number" int NOT NULL,
  "duration" int,
  "published_at" timestamptz,
  "description" text,
  "thumbnail_url" text,
  "status" varchar(20) DEFAULT 'Active',
  "is_live" boolean DEFAULT false,
  "is_deleted" boolean DEFAULT false,
  "created_by" bigint,
  "created_by_name" varchar(500),
  "created_at" timestamptz DEFAULT (now()),
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (now()),
  "deleted_by" bigint,
  "deleted_by_name" varchar(500),
  "deleted_at" timestamptz
);

CREATE TABLE "media"."episode_audit" (
  "id" BIGSERIAL PRIMARY KEY,
  "audited_id" bigint,
  "updated_by" bigint,
  "updated_by_name" varchar(500),
  "updated_at" timestamptz DEFAULT (now()),
  "changes" JSONB
);

CREATE INDEX "idx_episodes_media_sequence" ON "media"."episode" ("media_id", "sequence_number");

COMMENT ON COLUMN "media"."media"."media_url" IS 'if not a series, this will be the main media url';

COMMENT ON COLUMN "media"."media"."status" IS 'For specifying "Draft", "Active"';

COMMENT ON COLUMN "media"."episode"."status" IS 'For specifying "Draft", "Active"';

ALTER TABLE "media"."media_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "media"."media" ("id");

ALTER TABLE "media"."episode" ADD FOREIGN KEY ("media_id") REFERENCES "media"."media" ("id");

ALTER TABLE "media"."episode_audit" ADD FOREIGN KEY ("audited_id") REFERENCES "media"."episode" ("id");


COMMIT;

/* SQL/11Content.sql */

BEGIN;

-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2025-01-25T12:24:47.500Z

CREATE SCHEMA "content";

CREATE TABLE "content"."redline" (
  "id" BIGSERIAL PRIMARY KEY,
  "thumbnail_url" text,
  "title" varchar(1000) NOT NULL,
  "description" text,
  "content_body" text,
  "category" varchar(1000),
  "station_details" JSONB,
  "published_at" timestamptz,
  "redirect_url" text,
  "status" varchar(20) DEFAULT 'Draft',
  "is_featured" boolean DEFAULT false,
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

CREATE TABLE "content"."web_story" (
  "id" BIGSERIAL PRIMARY KEY,
  "title" varchar(1000) NOT NULL,
  "video_url" text,
  "station_details" JSONB,
  "group_tag_details" JSONB,
  "language_details" JSONB,
  "published_at" timestamptz,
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

COMMENT ON COLUMN "content"."redline"."status" IS 'For specifying "Draft", "Active"';

COMMENT ON COLUMN "content"."web_story"."status" IS 'For specifying "Draft", "Active"';


COMMIT;

/* SQL/12Contest.sql */

BEGIN;

-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2025-02-06T06:03:53.996Z

CREATE SCHEMA "contest";

CREATE TABLE "contest"."talent_hunt" (
  "id" BIGSERIAL PRIMARY KEY,
  "title" varchar(1000) NOT NULL,
  "category_detail" JSONB,
  "description" text,
  "terms_and_conditions" text,
  "entry_start_date" timestamptz,
  "entry_end_date" timestamptz,
  "contest_end_date" timestamptz,
  "station_details" JSONB,
  "cover_image_url" text,
  "mobile_cover_image_url" text,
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

CREATE TABLE "contest"."participant" (
  "id" BIGSERIAL PRIMARY KEY,
  "talent_hunt_id" bigint,
  "name" varchar(1000) NOT NULL,
  "email" varchar(1000),
  "contact_number" varchar(1000),
  "country_details" JSONB,
  "state_details" JSONB,
  "city_details" JSONB,
  "submission_url" text,
  "submission_comment" text,
  "status" varchar(20) DEFAULT 'Registered',
  "vote_count" bigint,
  "is_active" boolean DEFAULT false,
  "is_deleted" boolean DEFAULT false,
  "created_at" timestamptz DEFAULT (now()),
  "updated_at" timestamptz,
  "deleted_at" timestamptz
);

COMMENT ON COLUMN "contest"."talent_hunt"."status" IS 'For specifying "Draft", "Registration", "Voting", "Completed"';

COMMENT ON COLUMN "contest"."participant"."status" IS 'For specifying "Registered", "Shortlisted", "Rejected","Winner';

ALTER TABLE "contest"."participant" ADD FOREIGN KEY ("talent_hunt_id") REFERENCES "contest"."talent_hunt" ("id");


COMMIT;

/* SQL/14File-Pre.sql */

BEGIN;

CREATE EXTENSION IF NOT EXISTS "uuid-ossp";


COMMIT;

/* SQL/14File.sql */

BEGIN;

-- SQL dump generated using DBML (dbml.dbdiagram.io)
-- Database: PostgreSQL
-- Generated at: 2024-12-31T13:16:23.141Z

CREATE SCHEMA "file";

CREATE TABLE "file"."files" (
  "id" uuid PRIMARY KEY DEFAULT (uuid_generate_v4()),
  "file_name" varchar NOT NULL,
  "file_url" varchar NOT NULL,
  "file_path" varchar NOT NULL,
  "file_type" varchar NOT NULL,
  "mime_type" varchar NOT NULL,
  "size" bigint NOT NULL,
  "storage_type" varchar NOT NULL,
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

CREATE INDEX ON "file"."files" ("status");

CREATE INDEX ON "file"."files" ("created_at");

CREATE INDEX ON "file"."file_usage_tracking" ("file_id");

CREATE INDEX ON "file"."file_usage_tracking" ("accessed_at");

COMMENT ON COLUMN "file"."files"."file_name" IS 'Original name of the file';

COMMENT ON COLUMN "file"."files"."file_url" IS 'URL or path to access the file';

COMMENT ON COLUMN "file"."files"."file_path" IS 'Path to access the file';

COMMENT ON COLUMN "file"."files"."file_type" IS 'Type of file (RJ_PHOTO, STATION_LOGO, SHOW_THUMBNAIL, EVENT_BANNER, GENERAL,...ETC)';

COMMENT ON COLUMN "file"."files"."mime_type" IS 'MIME type of the file';

COMMENT ON COLUMN "file"."files"."size" IS 'Size in bytes';

COMMENT ON COLUMN "file"."files"."storage_type" IS 'AWS_S3 or LOCAL_STORAGE';

COMMENT ON COLUMN "file"."files"."metadata" IS 'Additional metadata like title, description, tags';

COMMENT ON COLUMN "file"."files"."status" IS 'ACTIVE or DELETED';

ALTER TABLE "file"."file_usage_tracking" ADD FOREIGN KEY ("file_id") REFERENCES "file"."files" ("id");


COMMIT;

/* SQL/15UserPreference.sql */

BEGIN;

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


COMMIT;

