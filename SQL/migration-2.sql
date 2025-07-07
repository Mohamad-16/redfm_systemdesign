ALTER TABLE profile.profile 
ADD COLUMN meta_title TEXT,
ADD COLUMN meta_description TEXT,
ADD COLUMN meta_keywords TEXT;


ALTER TABLE media.media 
ADD COLUMN meta_title TEXT,
ADD COLUMN meta_description TEXT,
ADD COLUMN meta_keywords TEXT;

update media.media set  meta_keywords = seo_keywords;

ALTER TABLE media.media 
DROP COLUMN seo_keywords;


ALTER TABLE event.event 
ADD COLUMN meta_title TEXT,
ADD COLUMN meta_description TEXT,
ADD COLUMN meta_keywords TEXT;

ALTER TABLE event.event 
DROP COLUMN seo_keywords_details;


ALTER TABLE content.redline
ADD COLUMN meta_title TEXT,
ADD COLUMN meta_description TEXT,
ADD COLUMN meta_keywords TEXT;


ALTER TABLE station.station
ADD COLUMN meta_title TEXT,
ADD COLUMN meta_description TEXT,
ADD COLUMN meta_keywords TEXT;

update station.station set meta_keywords = seo_keywords ,meta_description = seo_description;

ALTER TABLE station.station 
DROP COLUMN seo_keywords,
DROP COLUMN seo_description;


ALTER TABLE contest.talent_hunt
ADD COLUMN meta_title TEXT,
ADD COLUMN meta_description TEXT,
ADD COLUMN meta_keywords TEXT;


ALTER TABLE master.config
ADD COLUMN audio_meta_title TEXT,
ADD COLUMN audio_meta_description TEXT,
ADD COLUMN audio_meta_keywords TEXT,
ADD COLUMN video_meta_title TEXT,
ADD COLUMN video_meta_description TEXT,
ADD COLUMN video_meta_keywords TEXT,
ADD COLUMN event_meta_title TEXT,
ADD COLUMN event_meta_description TEXT,
ADD COLUMN event_meta_keywords TEXT,
ADD COLUMN redline_meta_title TEXT,
ADD COLUMN redline_meta_description TEXT,
ADD COLUMN redline_meta_keywords TEXT,
ADD COLUMN copy_right_text TEXT;

ALTER TABLE master.config
DROP COLUMN meta_description,
DROP COLUMN meta_keywords;


ALTER TABLE master.config
ADD COLUMN id varchar(500);

delete from master.config where id is null;
insert into master.config (
    "id",
    "default_station_id",
    "international_default_station_id",
    "copy_right_text",
    "updated_at",
    "audio_meta_title",
    "audio_meta_description",
    "audio_meta_keywords",
    "video_meta_title",
    "video_meta_description",
    "video_meta_keywords",
    "event_meta_title",
    "event_meta_description",
    "event_meta_keywords",
    "redline_meta_title",
    "redline_meta_description",
    "redline_meta_keywords") 
values (
    'CONFIG',
    1 ,
    1,
    'Copyright @ 2025 All Rights Reserved',
     now(),
    'Audio Meta Title',
    'Audio Meta Description',
    'Audio Meta Keywords',
    'Video Meta Title',
    'Video Meta Description',
    'Video Meta Keywords',
    'Event Meta Title',
    'Event Meta Description',
    'Event Meta Keywords',
    'Redline Meta Title',
    'Redline Meta Description',
    'Redline Meta Keywords');

ALTER TABLE master.config add constraint pk_config primary key (id);




ALTER TABLE customer.request_submissions
ADD COLUMN department varchar(100);



