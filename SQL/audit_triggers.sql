-- Generic audit function (if not already created)
CREATE OR REPLACE FUNCTION audit_changes_generic(table_name text)
RETURNS TRIGGER AS $$
DECLARE
    changes JSONB;
BEGIN
    -- Convert old and new rows to JSONB
    IF OLD IS DISTINCT FROM NEW THEN
        changes := jsonb_diff(                -- JSON difference function
            row_to_json(OLD)::jsonb, 
            row_to_json(NEW)::jsonb
        );                                   -- The changes captured

        EXECUTE format('INSERT INTO %I_audit (audited_id, updated_by, updated_by_name, updated_at, changes) VALUES ($1, $2, $3, NOW(), $4)', table_name)
        USING OLD.id, NEW.updated_by, NEW.updated_by_name, changes;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Generic JSON diff function (if not already created)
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
DROP TRIGGER IF EXISTS station_audit_trigger ON station;
CREATE TRIGGER station_audit_trigger
    BEFORE UPDATE ON station
    FOR EACH ROW
    EXECUTE FUNCTION audit_changes_generic('station');

DROP TRIGGER IF EXISTS role_audit_trigger ON role;
CREATE TRIGGER role_audit_trigger
    BEFORE UPDATE ON role
    FOR EACH ROW
    EXECUTE FUNCTION audit_changes_generic('role');

-- 2. Show Microservice Triggers
DROP TRIGGER IF EXISTS show_audit_trigger ON show;
CREATE TRIGGER show_audit_trigger
    BEFORE UPDATE ON show
    FOR EACH ROW
    EXECUTE FUNCTION audit_changes_generic('show');

-- 3. Customer Microservice Triggers
DROP TRIGGER IF EXISTS customer_audit_trigger ON customer;
CREATE TRIGGER customer_audit_trigger
    BEFORE UPDATE ON customer
    FOR EACH ROW
    EXECUTE FUNCTION audit_changes_generic('customer');

-- 4. CMS User Authentication Microservice Triggers
DROP TRIGGER IF EXISTS cms_user_audit_trigger ON cms_user;
CREATE TRIGGER cms_user_audit_trigger
    BEFORE UPDATE ON cms_user
    FOR EACH ROW
    EXECUTE FUNCTION audit_changes_generic('cms_user');

-- 5. Artist Profile Microservice Triggers
DROP TRIGGER IF EXISTS artist_profile_audit_trigger ON artist_profile;
CREATE TRIGGER artist_profile_audit_trigger
    BEFORE UPDATE ON artist_profile
    FOR EACH ROW
    EXECUTE FUNCTION audit_changes_generic('artist_profile');

-- 6. Media Microservice Triggers
DROP TRIGGER IF EXISTS media_audit_trigger ON media;
CREATE TRIGGER media_audit_trigger
    BEFORE UPDATE ON media
    FOR EACH ROW
    EXECUTE FUNCTION audit_changes_generic('media');

DROP TRIGGER IF EXISTS episodes_audit_trigger ON episodes;
CREATE TRIGGER episodes_audit_trigger
    BEFORE UPDATE ON episodes
    FOR EACH ROW
    EXECUTE FUNCTION audit_changes_generic('episodes');

-- Note: Each trigger should be executed in its respective database/schema
-- You may need to modify the schema names based on your microservice setup
