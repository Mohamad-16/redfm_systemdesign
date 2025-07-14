-- Add new columns for image_url and video_url
ALTER TABLE master.banner
ADD column if not exists image_url text,
ADD COLUMN if not exists video_url text;

-- Update the new columns based on media_type
UPDATE master.banner
SET image_url = CASE WHEN media_type = 'Image' THEN media_url ELSE NULL END,
    video_url = CASE WHEN media_type = 'Video' THEN media_url ELSE NULL END;

-- Optionally, you can drop the media_url column if it's no longer needed
-- ALTER TABLE master.banner ALTER COLUMN media_url DROP NOT NULL;
