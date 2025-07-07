BEGIN;
DO $$
DECLARE
    prof RECORD;
    updated_show_details JSONB;
    item JSONB;
    new_item JSONB;
    show_data RECORD;
    seen_show_ids INT[];
    current_show_id INT;
BEGIN
    FOR prof IN SELECT id, show_details FROM profile.profile WHERE show_details IS NOT NULL LOOP
        updated_show_details := '[]'::jsonb;
        seen_show_ids := '{}';  -- reset seen showIds for each profile

        FOR item IN SELECT * FROM jsonb_array_elements(prof.show_details) LOOP
            -- Validate showId exists and cast to INT
            BEGIN
                current_show_id := (item->>'showId')::int;
            EXCEPTION WHEN others THEN
                CONTINUE; -- skip if invalid showId
            END;

            -- Skip duplicates
            IF current_show_id = ANY(seen_show_ids) THEN
                CONTINUE;
            END IF;

            -- Mark this showId as seen
            seen_show_ids := array_append(seen_show_ids, current_show_id);

            -- Fetch latest show data
            SELECT id, name, timings
            INTO show_data
            FROM show.show
            WHERE id = current_show_id;

            IF show_data IS NOT NULL THEN
                -- Correct showName and timings
                new_item := jsonb_set(item, '{showName}', to_jsonb(show_data.name)::text::jsonb);
                new_item := jsonb_set(new_item, '{timings}', to_jsonb(show_data.timings)::text::jsonb);
                updated_show_details := updated_show_details || new_item;
            END IF;
        END LOOP;

        -- Only update if changed
        IF updated_show_details IS DISTINCT FROM prof.show_details THEN
            UPDATE profile.profile
            SET show_details = updated_show_details
            WHERE id = prof.id;
        END IF;
    END LOOP;
END $$;

COMMIT;   -- Uncomment to apply
-- ROLLBACK; -- Run this manually to undo

