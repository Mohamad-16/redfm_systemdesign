-- Generic audit function (if not already created)
CREATE OR REPLACE FUNCTION audit_changes_generic(schema_name text, table_name text)
RETURNS TRIGGER AS $$
DECLARE
    changes JSONB;
BEGIN
    -- Convert old and new rows to JSONB
    IF OLD IS DISTINCT FROM NEW THEN
        changes := jsonb_diff(                
            row_to_json(OLD)::jsonb, 
            row_to_json(NEW)::jsonb
        );                                   

        -- Use schema_name for both the table and its audit table
        EXECUTE format('INSERT INTO %I.%I_audit (audited_id, updated_by, updated_by_name, updated_at, changes) VALUES ($1, $2, $3, NOW(), $4)', 
            schema_name, table_name)
        USING OLD.id, NEW.updated_by, NEW.updated_by_name, changes;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Keep the jsonb_diff function as is since it's schema-independent
CREATE OR REPLACE FUNCTION jsonb_diff(val1 JSONB, val2 JSONB)
RETURNS JSONB AS $$
BEGIN
    RETURN (
        SELECT jsonb_object_agg(key, value)
        FROM (
            SELECT key, 
                CASE
                    WHEN val1->key IS DISTINCT FROM val2->key THEN jsonb_build_object('old', val1->key, 'new', val2->key)
                    ELSE NULL
                END AS value
            FROM jsonb_each(val1) AS a(key, value)
            UNION ALL
            SELECT key, jsonb_build_object('old', NULL, 'new', val2->key)
            FROM jsonb_each(val2) AS a(key, value)
            WHERE val1->key IS NULL
        ) AS diffs
        WHERE value IS NOT NULL
    );
END;
$$ LANGUAGE plpgsql;

-- 1. Station Microservice Triggers
DROP TRIGGER IF EXISTS station_audit_trigger ON station.station;
CREATE TRIGGER station_audit_trigger
    BEFORE UPDATE ON station.station
    FOR EACH ROW
    EXECUTE FUNCTION audit_changes_generic('station', 'station');

DROP TRIGGER IF EXISTS role_audit_trigger ON station.role;
CREATE TRIGGER role_audit_trigger
    BEFORE UPDATE ON station.role
    FOR EACH ROW
    EXECUTE FUNCTION audit_changes_generic('station', 'role');

-- 2. Show Microservice Triggers
DROP TRIGGER IF EXISTS show_audit_trigger ON show.show;
CREATE TRIGGER show_audit_trigger
    BEFORE UPDATE ON show.show
    FOR EACH ROW
    EXECUTE FUNCTION audit_changes_generic('show', 'show');

-- 3. Customer Microservice Triggers
DROP TRIGGER IF EXISTS customer_audit_trigger ON customer.customer;
CREATE TRIGGER customer_audit_trigger
    BEFORE UPDATE ON customer.customer
    FOR EACH ROW
    EXECUTE FUNCTION audit_changes_generic('customer', 'customer');

-- 4. CMS User Authentication Microservice Triggers
DROP TRIGGER IF EXISTS cms_user_audit_trigger ON cms.cms_user;
CREATE TRIGGER cms_user_audit_trigger
    BEFORE UPDATE ON cms.cms_user
    FOR EACH ROW
    EXECUTE FUNCTION audit_changes_generic('cms', 'cms_user');

-- 5. Artist Profile Microservice Triggers
DROP TRIGGER IF EXISTS artist_profile_audit_trigger ON profile.artist_profile;
CREATE TRIGGER artist_profile_audit_trigger
    BEFORE UPDATE ON profile.artist_profile
    FOR EACH ROW
    EXECUTE FUNCTION audit_changes_generic('profile', 'artist_profile');

-- 6. Media Microservice Triggers
DROP TRIGGER IF EXISTS media_audit_trigger ON media.media;
CREATE TRIGGER media_audit_trigger
    BEFORE UPDATE ON media.media
    FOR EACH ROW
    EXECUTE FUNCTION audit_changes_generic('media', 'media');

DROP TRIGGER IF EXISTS episodes_audit_trigger ON media.episodes;
CREATE TRIGGER episodes_audit_trigger
    BEFORE UPDATE ON media.episodes
    FOR EACH ROW
    EXECUTE FUNCTION audit_changes_generic('media', 'episodes');