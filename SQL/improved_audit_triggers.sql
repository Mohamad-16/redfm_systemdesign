-- Enhanced JSON diff function with nested comparison
CREATE OR REPLACE FUNCTION jsonb_diff_enhanced(val1 JSONB, val2 JSONB)
RETURNS JSONB AS $$
BEGIN
    RETURN (
        SELECT jsonb_object_agg(key, value)
        FROM (
            SELECT key,
                CASE
                    WHEN jsonb_typeof(val1->key) = 'object' 
                         AND jsonb_typeof(val2->key) = 'object' 
                    THEN 
                        jsonb_diff_enhanced(val1->key, val2->key)
                    WHEN val1->key IS DISTINCT FROM val2->key 
                    THEN 
                        jsonb_build_object('old', val1->key, 'new', val2->key)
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

-- Enhanced audit function for all operations (INSERT, UPDATE, DELETE)
CREATE OR REPLACE FUNCTION audit_changes_enhanced()
RETURNS TRIGGER AS $$
DECLARE
    changes JSONB;
    operation_type TEXT;
    audit_table_name TEXT;
    current_user_id BIGINT;
    current_user_name TEXT;
BEGIN
    -- Set the audit table name
    audit_table_name := TG_TABLE_NAME || '_audit';
    
    -- Determine operation type
    IF TG_OP = 'INSERT' THEN
        operation_type := 'INSERT';
        changes := jsonb_build_object('new_record', row_to_json(NEW)::jsonb);
        current_user_id := NEW.created_by;
        current_user_name := NEW.created_by_name;
    ELSIF TG_OP = 'UPDATE' THEN
        operation_type := 'UPDATE';
        -- Special handling for soft delete
        IF OLD.is_deleted = 0 AND NEW.is_deleted = 1 THEN
            operation_type := 'SOFT_DELETE';
        END IF;
        -- Compute changes using enhanced diff
        changes := jsonb_diff_enhanced(row_to_json(OLD)::jsonb, row_to_json(NEW)::jsonb);
        current_user_id := NEW.updated_by;
        current_user_name := NEW.updated_by_name;
    ELSIF TG_OP = 'DELETE' THEN
        operation_type := 'DELETE';
        changes := jsonb_build_object('deleted_record', row_to_json(OLD)::jsonb);
        current_user_id := OLD.deleted_by;
        current_user_name := OLD.deleted_by_name;
    END IF;

    -- Add operation type to changes
    changes := jsonb_set(changes, '{operation_type}', to_jsonb(operation_type));

    -- Insert into audit table
    EXECUTE format(
        'INSERT INTO %I (
            audited_id, 
            updated_by, 
            updated_by_name, 
            updated_at, 
            changes
        ) VALUES ($1, $2, $3, NOW(), $4)',
        audit_table_name
    ) USING 
        CASE 
            WHEN TG_OP = 'INSERT' THEN NEW.id 
            ELSE OLD.id 
        END,
        current_user_id,
        current_user_name,
        changes;

    IF TG_OP = 'DELETE' THEN
        RETURN OLD;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Example trigger for station table (repeat for each table)
DROP TRIGGER IF EXISTS station_audit_trigger ON station;
CREATE TRIGGER station_audit_trigger
    AFTER INSERT OR UPDATE OR DELETE ON station
    FOR EACH ROW
    EXECUTE FUNCTION audit_changes_enhanced();

-- Add these settings at the database level for better concurrency handling
-- ALTER DATABASE your_database SET default_transaction_isolation TO 'repeatable read';

-- Function to clean up old audit records (optional)
CREATE OR REPLACE FUNCTION cleanup_audit_records(
    retention_days INTEGER,
    batch_size INTEGER DEFAULT 1000
)
RETURNS INTEGER AS $$
DECLARE
    tables_to_clean RECORD;
    deleted_count INTEGER := 0;
    cleanup_date TIMESTAMP;
BEGIN
    cleanup_date := NOW() - (retention_days || ' days')::INTERVAL;

    FOR tables_to_clean IN 
        SELECT table_name 
        FROM information_schema.tables 
        WHERE table_name LIKE '%_audit'
    LOOP
        EXECUTE format('
            WITH deleted AS (
                DELETE FROM %I 
                WHERE updated_at < $1
                LIMIT $2
                RETURNING 1
            )
            SELECT COUNT(*) FROM deleted',
            tables_to_clean.table_name
        ) USING cleanup_date, batch_size
        INTO deleted_count;
    END LOOP;

    RETURN deleted_count;
END;
$$ LANGUAGE plpgsql;

-- Example usage for all microservices
-- Station Microservice
DROP TRIGGER IF EXISTS station_audit_trigger ON station;
CREATE TRIGGER station_audit_trigger
    AFTER INSERT OR UPDATE OR DELETE ON station
    FOR EACH ROW
    EXECUTE FUNCTION audit_changes_enhanced();

DROP TRIGGER IF EXISTS role_audit_trigger ON role;
CREATE TRIGGER role_audit_trigger
    AFTER INSERT OR UPDATE OR DELETE ON role
    FOR EACH ROW
    EXECUTE FUNCTION audit_changes_enhanced();

-- Show Microservice
DROP TRIGGER IF EXISTS show_audit_trigger ON show;
CREATE TRIGGER show_audit_trigger
    AFTER INSERT OR UPDATE OR DELETE ON show
    FOR EACH ROW
    EXECUTE FUNCTION audit_changes_enhanced();

-- Customer Microservice
DROP TRIGGER IF EXISTS customer_audit_trigger ON customer;
CREATE TRIGGER customer_audit_trigger
    AFTER INSERT OR UPDATE OR DELETE ON customer
    FOR EACH ROW
    EXECUTE FUNCTION audit_changes_enhanced();

-- CMS User Authentication Microservice
DROP TRIGGER IF EXISTS cms_user_audit_trigger ON cms_user;
CREATE TRIGGER cms_user_audit_trigger
    AFTER INSERT OR UPDATE OR DELETE ON cms_user
    FOR EACH ROW
    EXECUTE FUNCTION audit_changes_enhanced();

-- Artist Profile Microservice
DROP TRIGGER IF EXISTS artist_profile_audit_trigger ON artist_profile;
CREATE TRIGGER artist_profile_audit_trigger
    AFTER INSERT OR UPDATE OR DELETE ON artist_profile
    FOR EACH ROW
    EXECUTE FUNCTION audit_changes_enhanced();

-- Media Microservice
DROP TRIGGER IF EXISTS media_audit_trigger ON media;
CREATE TRIGGER media_audit_trigger
    AFTER INSERT OR UPDATE OR DELETE ON media
    FOR EACH ROW
    EXECUTE FUNCTION audit_changes_enhanced();

DROP TRIGGER IF EXISTS episodes_audit_trigger ON episodes;
CREATE TRIGGER episodes_audit_trigger
    AFTER INSERT OR UPDATE OR DELETE ON episodes
    FOR EACH ROW
    EXECUTE FUNCTION audit_changes_enhanced();

-- Note: Execute these in each microservice's database
-- Consider adding appropriate indexes on the audit tables:
/*
CREATE INDEX IF NOT EXISTS idx_station_audit_updated_at ON station_audit(updated_at);
CREATE INDEX IF NOT EXISTS idx_station_audit_audited_id ON station_audit(audited_id);
-- Repeat for other audit tables
*/
