-- Create the new banner_page_mapping table
CREATE TABLE master.banner_page_mapping (
    id BIGSERIAL PRIMARY KEY,
    banner_id BIGINT NOT NULL REFERENCES master.banner(id) ON DELETE CASCADE,
    banner_page_id BIGINT NOT NULL REFERENCES master.banner_page(id) ON DELETE CASCADE,
    created_by BIGINT NOT NULL,
    created_by_name VARCHAR(500) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT unique_banner_page_mapping UNIQUE (banner_id, banner_page_id)
);

-- Create indexes for better query performance
CREATE INDEX idx_banner_page_mapping_banner_id ON master.banner_page_mapping(banner_id);
CREATE INDEX idx_banner_page_mapping_banner_page_id ON master.banner_page_mapping(banner_page_id);

-- Migrate existing banner-page relationships to the new mapping table
INSERT INTO master.banner_page_mapping (banner_id, banner_page_id, created_by, created_by_name, created_at)
SELECT 
    b.id as banner_id,
    b.banner_page_id,
    b.created_by,
    b.created_by_name,
    b.created_at
FROM master.banner b
WHERE b.banner_page_id IS NOT NULL;

-- Remove the old banner_page_id column from banner table
ALTER TABLE master.banner DROP COLUMN banner_page_id;