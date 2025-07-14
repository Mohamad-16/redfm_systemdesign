CREATE TABLE
    "content"."instagram_post" (
        "id" bigserial PRIMARY KEY,
        "title" varchar(1000) NOT NULL,
        "post_url" varchar NOT NULL,
        "station_details" jsonb,
        "weight" int NOT NULL DEFAULT 0,
        "created_at" timestamp NOT NULL DEFAULT (now ()),
        "updated_at" timestamp NOT NULL DEFAULT (now ()),
        "is_live" boolean NOT NULL DEFAULT false,
        "is_deleted" boolean NOT NULL DEFAULT false,
        "created_by" bigint,
        "created_by_name" varchar(500),
        "updated_by" bigint,
        "updated_by_name" varchar(500),
        "deleted_by" bigint,
        "deleted_by_name" varchar(500)
    );

INSERT INTO
    station.permission_group (group_name, display_order)
VALUES
    ('Instagram', 16), -- Instagram - view,add, publish


INSERT INTO station.permission (group_id, permission_id, display_name, description, display_order) VALUES

    -- Instagram permissions
    (
        (
            SELECT
                id
            FROM
                station.permission_group
            WHERE
                group_name = 'Instagram'
        ),
        'instagram.view',
        'View Instagram',
        'Can view instagram content',
        0
    ),
    (
        (
            SELECT
                id
            FROM
                station.permission_group
            WHERE
                group_name = 'Instagram'
        ),
        'instagram.add',
        'Add/Edit Instagram',
        'Can add new instagram content and edit existing ones',
        1
    ),
    (
        (
            SELECT
                id
            FROM
                station.permission_group
            WHERE
                group_name = 'Instagram'
        ),
        'instagram.publish',
        'Publish Instagram',
        'Can publish or unpublish instagram content',
        2
    );
ALTER TABLE station.station ADD whatsapp_channel_url text NULL;


