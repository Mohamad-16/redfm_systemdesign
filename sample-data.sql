-- Sample data for Media and Episodes
-- Set search path
SET search_path TO media;

-- Insert sample Audio Media
INSERT INTO media (title, description, media_type, thumbnail_url, seo_keywords, social_media_links, status, is_live, created_by, updated_by, created_at, updated_at)
VALUES
    ('Morning Show with RJ Karan', 'Start your day with energetic music and fun conversations', 'Audio', 'https://redfm.com/thumbnails/morning-show.jpg', 
    'morning show, RJ Karan, music, entertainment', '{"facebook": "https://fb.com/morningshow", "instagram": "https://instagram.com/morningshow"}', 'Active', true,  1, 1, NOW(), NOW()),
    
    ('Evening Drive with RJ Priya', 'Your perfect companion for evening commute', 'Audio', 'https://redfm.com/thumbnails/evening-drive.jpg',
    'evening show, drive time, RJ Priya', '{"facebook": "https://fb.com/eveningdrive", "twitter": "https://twitter.com/eveningdrive"}', 'Active', true,  1, 1, NOW(), NOW()),
    
    ('Late Night Love', 'Romantic melodies and love stories', 'Audio', 'https://redfm.com/thumbnails/late-night-love.jpg',
    'love songs, romantic, night show', '{"instagram": "https://instagram.com/latenightlove"}', 'Active', true,  1, 1, NOW(), NOW());

-- Insert sample Video Media
INSERT INTO media (title, description, media_type, thumbnail_url, seo_keywords, social_media_links, status, is_live,  created_by, updated_by, created_at, updated_at)
VALUES
    ('Behind the Mic', 'Get to know your favorite RJs', 'Video', 'https://redfm.com/thumbnails/behind-the-mic.jpg',
    'RJ interviews, studio tour, behind scenes', '{"youtube": "https://youtube.com/behindthemic", "instagram": "https://instagram.com/behindthemic"}', 'Active', true,  1, 1, NOW(), NOW()),
    
    ('Live Concert Series', 'Exclusive live performances by top artists', 'Video', 'https://redfm.com/thumbnails/live-concert.jpg',
    'live music, concerts, performances', '{"youtube": "https://youtube.com/liveconcerts", "facebook": "https://fb.com/liveconcerts"}', 'Active', true,  1, 1, NOW(), NOW());

-- Insert Episodes for Morning Show
INSERT INTO episode (media_id, title, description, episode_url, sequence_number,episode_number,  status, is_live, created_by, updated_by, created_at, updated_at)
VALUES
    (1, 'Monday Motivation', 'Kickstart your week with positivity', 'https://redfm.com/episodes/morning-show/ep1.mp3', 1,1,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (1, 'Wellness Wednesday', 'Health tips and energetic music', 'https://redfm.com/episodes/morning-show/ep2.mp3', 2,2,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (1, 'RJ Karan Interview', 'Get to know RJ Karan', 'https://redfm.com/episodes/morning-show/ep3.mp3', 3,3,
      'Active', true,  1, 1, NOW(), NOW()),

    (1, 'RJ Priya Interview', 'Get to know RJ Priya', 'https://redfm.com/episodes/morning-show/ep4.mp3', 4,4,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (1, 'RJ Karan Interview', 'Get to know RJ Karan', 'https://redfm.com/episodes/morning-show/ep5.mp3', 5,5,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (1, 'RJ Priya Interview', 'Get to know RJ Priya', 'https://redfm.com/episodes/morning-show/ep6.mp3', 6,6,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (1, 'RJ Karan Interview', 'Get to know RJ Karan', 'https://redfm.com/episodes/morning-show/ep7.mp3', 7,7,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (1, 'RJ Priya Interview', 'Get to know RJ Priya', 'https://redfm.com/episodes/morning-show/ep8.mp3', 8,8,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (1, 'RJ Karan Interview', 'Get to know RJ Karan', 'https://redfm.com/episodes/morning-show/ep9.mp3', 9,9,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (1, 'RJ Priya Interview', 'Get to know RJ Priya', 'https://redfm.com/episodes/morning-show/ep10.mp3', 10,10,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (1, 'RJ Karan Interview', 'Get to know RJ Karan', 'https://redfm.com/episodes/morning-show/ep11.mp3', 11,11,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (1, 'RJ Priya Interview', 'Get to know RJ Priya', 'https://redfm.com/episodes/morning-show/ep12.mp3', 12,12,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (1, 'RJ Karan Interview', 'Get to know RJ Karan', 'https://redfm.com/episodes/morning-show/ep13.mp3', 13,13,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (1, 'RJ Priya Interview', 'Get to know RJ Priya', 'https://redfm.com/episodes/morning-show/ep14.mp3', 14,14,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (1, 'RJ Karan Interview', 'Get to know RJ Karan', 'https://redfm.com/episodes/morning-show/ep15.mp3', 15,15,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (1, 'RJ Priya Interview', 'Get to know RJ Priya', 'https://redfm.com/episodes/morning-show/ep16.mp3', 16,16,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (1, 'RJ Karan Interview', 'Get to know RJ Karan', 'https://redfm.com/episodes/morning-show/ep17.mp3', 17,17,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (1, 'RJ Priya Interview', 'Get to know RJ Priya', 'https://redfm.com/episodes/morning-show/ep18.mp3', 18,18,
      'Active', true,  1, 1, NOW(), NOW()), 
    
    (1, 'RJ Karan Interview', 'Get to know RJ Karan', 'https://redfm.com/episodes/morning-show/ep19.mp3', 19,19,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (1, 'RJ Priya Interview', 'Get to know RJ Priya', 'https://redfm.com/episodes/morning-show/ep20.mp3', 20,20,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (1, 'RJ Karan Interview', 'Get to know RJ Karan', 'https://redfm.com/episodes/morning-show/ep21.mp3', 21,21,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (1, 'RJ Priya Interview', 'Get to know RJ Priya', 'https://redfm.com/episodes/morning-show/ep22.mp3', 22,22,
      'Active', true,  1, 1, NOW(), NOW()), 
    
    (1, 'RJ Karan Interview', 'Get to know RJ Karan', 'https://redfm.com/episodes/morning-show/ep23.mp3', 23,23,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (1, 'RJ Priya Interview', 'Get to know RJ Priya', 'https://redfm.com/episodes/morning-show/ep24.mp3', 24,24,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (1, 'RJ Karan Interview', 'Get to know RJ Karan', 'https://redfm.com/episodes/morning-show/ep25.mp3', 25,25,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (1, 'RJ Priya Interview', 'Get to know RJ Priya', 'https://redfm.com/episodes/morning-show/ep26.mp3', 26,26,
      'Active', true,  1, 1, NOW(), NOW()), 
    
    (1, 'RJ Karan Interview', 'Get to know RJ Karan', 'https://redfm.com/episodes/morning-show/ep27.mp3', 27,27,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (1, 'RJ Priya Interview', 'Get to know RJ Priya', 'https://redfm.com/episodes/morning-show/ep28.mp3', 28,28,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (1, 'RJ Karan Interview', 'Get to know RJ Karan', 'https://redfm.com/episodes/morning-show/ep29.mp3', 29,29,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (1, 'RJ Priya Interview', 'Get to know RJ Priya', 'https://redfm.com/episodes/morning-show/ep30.mp3', 30,30,
      'Active', true,  1, 1, NOW(), NOW());

-- Insert Episodes for Evening Drive
INSERT INTO episode (media_id, title, description, episode_url, sequence_number,episode_number,  status, is_live, created_by, updated_by, created_at, updated_at)
VALUES
    (2, 'Traffic Time Fun', 'Making traffic jams enjoyable', 'https://redfm.com/episodes/evening-drive/ep1.mp3', 1,1,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (2, 'Weekend Special', 'Special weekend edition', 'https://redfm.com/episodes/evening-drive/ep2.mp3', 2,2,
     'Active', true,  1, 1, NOW(), NOW()),
    (2, 'RJ Karan Interview', 'Get to know RJ Karan', 'https://redfm.com/episodes/evening-drive/ep3.mp3', 3,3,
     'Active', true,  1, 1, NOW(), NOW()),
    (2, 'RJ Priya Interview', 'Get to know RJ Priya', 'https://redfm.com/episodes/evening-drive/ep4.mp3', 4,4,
     'Active', true,  1, 1, NOW(), NOW()),
    (2, 'RJ Karan Interview', 'Get to know RJ Karan', 'https://redfm.com/episodes/evening-drive/ep5.mp3', 5,5,
     'Active', true,  1, 1, NOW(), NOW()),
    (2, 'RJ Priya Interview', 'Get to know RJ Priya', 'https://redfm.com/episodes/evening-drive/ep6.mp3', 6,6,
     'Active', true,  1, 1, NOW(), NOW()),
    (2, 'RJ Karan Interview', 'Get to know RJ Karan', 'https://redfm.com/episodes/evening-drive/ep7.mp3', 7,7,
     'Active', true,  1, 1, NOW(), NOW()),
    (2, 'RJ Priya Interview', 'Get to know RJ Priya', 'https://redfm.com/episodes/evening-drive/ep8.mp3', 8,8,
     'Active', true,  1, 1, NOW(), NOW()),
    (2, 'RJ Karan Interview', 'Get to know RJ Karan', 'https://redfm.com/episodes/evening-drive/ep9.mp3', 9,9,
     'Active', true,  1, 1, NOW(), NOW()),
    (2, 'RJ Priya Interview', 'Get to know RJ Priya', 'https://redfm.com/episodes/evening-drive/ep10.mp3', 10,10,
     'Active', true,  1, 1, NOW(), NOW()),
    (2, 'RJ Karan Interview', 'Get to know RJ Karan', 'https://redfm.com/episodes/evening-drive/ep11.mp3', 11,11,
     'Active', true,  1, 1, NOW(), NOW()),
    (2, 'RJ Priya Interview', 'Get to know RJ Priya', 'https://redfm.com/episodes/evening-drive/ep12.mp3', 12,12,
     'Active', true,  1, 1, NOW(), NOW()),
    (2, 'RJ Karan Interview', 'Get to know RJ Karan', 'https://redfm.com/episodes/evening-drive/ep13.mp3', 13,13,
     'Active', true,  1, 1, NOW(), NOW()),
    (2, 'RJ Priya Interview', 'Get to know RJ Priya', 'https://redfm.com/episodes/evening-drive/ep14.mp3', 14,14,
     'Active', true,  1, 1, NOW(), NOW()),
    (2, 'RJ Karan Interview', 'Get to know RJ Karan', 'https://redfm.com/episodes/evening-drive/ep15.mp3', 15,15,
     'Active', true,  1, 1, NOW(), NOW()),
    (2, 'RJ Priya Interview', 'Get to know RJ Priya', 'https://redfm.com/episodes/evening-drive/ep16.mp3', 16,16,
     'Active', true,  1, 1, NOW(), NOW()),
    (2, 'RJ Karan Interview', 'Get to know RJ Karan', 'https://redfm.com/episodes/evening-drive/ep17.mp3', 17,17,
     'Active', true,  1, 1, NOW(), NOW()),
    (2, 'RJ Priya Interview', 'Get to know RJ Priya', 'https://redfm.com/episodes/evening-drive/ep18.mp3', 18,18,
     'Active', true,  1, 1, NOW(), NOW()),      
    (2, 'RJ Karan Interview', 'Get to know RJ Karan', 'https://redfm.com/episodes/evening-drive/ep19.mp3', 19,19,
     'Active', true,  1, 1, NOW(), NOW()),
    (2, 'RJ Priya Interview', 'Get to know RJ Priya', 'https://redfm.com/episodes/evening-drive/ep20.mp3', 20,20,
     'Active', true,  1, 1, NOW(), NOW());


-- Insert Episodes for Behind the Mic (Video)
INSERT INTO episode (media_id, title, description, episode_url, sequence_number,episode_number,  status, is_live, created_by, updated_by, created_at, updated_at)
VALUES
    (4, 'RJ Karan Interview', 'Get to know RJ Karan', 'https://redfm.com/episodes/behind-the-mic/ep1.mp4', 1,1,
    'Active', true,  1, 1, NOW(), NOW()),
    
    (4, 'Studio Tour with RJ Priya', 'Tour our new studio', 'https://redfm.com/episodes/behind-the-mic/ep2.mp4', 2,2,
     'Active', true,  1, 1, NOW(), NOW());

-- Insert Episodes for Live Concert Series
INSERT INTO episode (media_id, title, description, episode_url, sequence_number,episode_number,  status, is_live, created_by, updated_by, created_at, updated_at)
VALUES
    (5, 'Arijit Singh Live', 'Exclusive performance by Arijit Singh', 'https://redfm.com/episodes/live-concert/ep1.mp4', 1,1,
      'Active', true,  1, 1, NOW(), NOW()),
    
    (5, 'Neha Kakkar Unplugged', 'Acoustic session with Neha Kakkar', 'https://redfm.com/episodes/live-concert/ep2.mp4', 2,2,
      'Active', true,  1, 1, NOW(), NOW());


-- Set search path
SET search_path TO station;

-- Insert station data
INSERT INTO station.station (
    name,
    tagline,
    logo_url,
    logo_footer_url,
    thumbnail_logo_url,
    phone_number,
    whatsapp_number,

    geo_coordinates,
    rj_details,
    language_details,
    show_details,
    country_detail,
    state_detail,
    city_detail,
    address,
    address_landmark,
    pin,
    social_media_link,
    seo_description,
    seo_keywords,
    created_by,
    created_by_name,
    created_at
) VALUES (
    'Red FM Chennai',
    'Bajaate Raho!',
    'https://redfm.in/chennai/logo.png',
    'https://redfm.in/chennai/logo-footer.png',
    'https://redfm.in/chennai/logo-thumb.png',
    '044-12345678',
    '+91-9876543210',
    true,
    '{"lat": 13.0827, "long": 80.2707}'::jsonb,
    '[]'::jsonb,
    '[{"uid": "1", "language_id": 1, "language_name": "Tamil"}]'::jsonb,
    '[]'::jsonb,
    '{"uid": "1", "country_id": 1, "country_name": "India"}'::jsonb,
    '{"uid": "1", "state_id": 1, "state_name": "Tamil Nadu"}'::jsonb,
    '{"uid": "1", "city_id": 1, "city_name": "Chennai"}'::jsonb,
    'Chennai, Tamil Nadu',
    'Near Central Station',
    '600001',
    '[{"uid": "1", "platform_id": 1, "platform_name": "Facebook", "url": "https://facebook.com/redfmchennai"}]'::jsonb,
    'Red FM Chennai - Tamil Nadu''s No.1 Radio Station',
    'radio station, chennai radio, tamil radio, red fm',
    1,
    'System',
    NOW()
) RETURNING id;