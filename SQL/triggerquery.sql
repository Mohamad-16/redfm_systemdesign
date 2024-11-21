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

        EXECUTE format('INSERT INTO %I_audit (role_id, updated_by, updated_by_name, updated_at, changes) VALUES ($1, $2, $3, NOW(), $4)', table_name)
        USING OLD.id, NEW.updated_by, NEW.updated_by_name, changes;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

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

CREATE TRIGGER role_audit_trigger
BEFORE UPDATE ON role
FOR EACH ROW
EXECUTE FUNCTION audit_changes_generic('role');