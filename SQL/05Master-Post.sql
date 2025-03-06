-- Master data for India locations
-- Country
INSERT INTO
    master.country (
        country_code,
        country_name,
        mobile_number_prefix,
        is_active
    )
VALUES
    ('IN', 'India', '+91', true);

-- States and Union Territories
INSERT INTO
    master.state (id,state_name, country_id, is_active)
VALUES
    -- States
    (1,'Andhra Pradesh', 1, true),
    (2,'Arunachal Pradesh', 1, true),
    (3,'Assam', 1, true),
    (4,'Bihar', 1, true),
    (5,'Chhattisgarh', 1, true),
    (6,'Goa', 1, true),
    (7,'Gujarat', 1, true),
    (8,'Haryana', 1, true),
    (9,'Himachal Pradesh', 1, true),
    (10,'Jharkhand', 1, true),
    (11,'Karnataka', 1, true),
    (12,'Kerala', 1, true),
    (13,'Madhya Pradesh', 1, true),
    (14,'Maharashtra', 1, true),
    (15,'Manipur', 1, true),
    (16,'Meghalaya', 1, true),
    (17,'Mizoram', 1, true),
    (18,'Nagaland', 1, true),
    (19,'Odisha', 1, true),
    (20,'Punjab', 1, true),
    (21,'Rajasthan', 1, true),
    (22,'Sikkim', 1, true),
    (23,'Tamil Nadu', 1, true),
    (24,'Telangana', 1, true),
    (25,'Tripura', 1, true),
    (26,'Uttar Pradesh', 1, true),
    (27,'Uttarakhand', 1, true),
    (28,'West Bengal', 1, true),
    -- Union Territories
    (29,'Andaman and Nicobar Islands', 1, true),
    (30,'Chandigarh', 1, true),
    (31,'Dadra and Nagar Haveli and Daman and Diu', 1, true),
    (32,'Delhi', 1, true),
    (33,'Jammu and Kashmir', 1, true),
    (34,'Ladakh', 1, true),
    (35,'Lakshadweep', 1, true),
    (36,'Puducherry', 1, true);

-- Major Cities for each State/UT
INSERT INTO
    master.city (city_name, state_id, country_id, is_active)
VALUES
    -- Andhra Pradesh
    ('Visakhapatnam', 1, 1, true),
    ('Vijayawada', 1, 1, true),
    ('Guntur', 1, 1, true),
    ('Tirupati', 1, 1, true),
    ('Rajamundry', 1, 1, true),
    ('Nellore', 1, 1, true),
    -- Arunachal Pradesh
    ('Itanagar', 2, 1, true),
    ('Naharlagun', 2, 1, true),
    ('Pasighat', 2, 1, true),
    -- Assam
    ('Guwahati', 3, 1, true),
    ('Silchar', 3, 1, true),
    ('Dibrugarh', 3, 1, true),
    -- Bihar
    ('Patna', 4, 1, true),
    ('Gaya', 4, 1, true),
    ('Bhagalpur', 4, 1, true),
    -- Chhattisgarh
    ('Raipur', 5, 1, true),
    ('Bhilai', 5, 1, true),
    ('Bilaspur', 5, 1, true),
    -- Goa
    ('Panaji', 6, 1, true),
    ('Margao', 6, 1, true),
    ('Vasco da Gama', 6, 1, true),
    -- Gujarat
    ('Ahmedabad', 7, 1, true),
    ('Surat', 7, 1, true),
    ('Vadodara', 7, 1, true),
    ('Rajkot', 7, 1, true),
    -- Haryana
    ('Gurugram', 8, 1, true),
    ('Faridabad', 8, 1, true),
    ('Panipat', 8, 1, true),
    -- Himachal Pradesh
    ('Shimla', 9, 1, true),
    ('Manali', 9, 1, true),
    ('Dharamshala', 9, 1, true),
    -- Jharkhand
    ('Ranchi', 10, 1, true),
    ('Jamshedpur', 10, 1, true),
    ('Dhanbad', 10, 1, true),
    -- Karnataka
    ('Bengaluru', 11, 1, true),
    ('Mysuru', 11, 1, true),
    ('Hubli-Dharwad', 11, 1, true),
    ('Mangaluru', 11, 1, true),
    -- Kerala
    ('Thiruvananthapuram', 12, 1, true),
    ('Kochi', 12, 1, true),
    ('Kozhikode', 12, 1, true),
    ('Thrissur', 12, 1, true),
    ('Kannur', 12, 1, true),
    -- Madhya Pradesh
    ('Bhopal', 13, 1, true),
    ('Indore', 13, 1, true),
    ('Jabalpur', 13, 1, true),
    ('Gwalior', 13, 1, true),
    -- Maharashtra
    ('Mumbai', 14, 1, true),
    ('Pune', 14, 1, true),
    ('Nagpur', 14, 1, true),
    ('Nashik', 14, 1, true),
    ('Aurangabad', 14, 1, true),
    ('Dhule', 14, 1, true),
    ('Nanded', 14, 1, true),
    -- Manipur
    ('Imphal', 15, 1, true),
    ('Thoubal', 15, 1, true),
    ('Bishnupur', 15, 1, true),
    -- Meghalaya
    ('Shillong', 16, 1, true),
    ('Tura', 16, 1, true),
    ('Jowai', 16, 1, true),
    -- Mizoram
    ('Aizawl', 17, 1, true),
    ('Lunglei', 17, 1, true),
    ('Champhai', 17, 1, true),
    -- Nagaland
    ('Kohima', 18, 1, true),
    ('Dimapur', 18, 1, true),
    ('Mokokchung', 18, 1, true),
    -- Odisha
    ('Bhubaneswar', 19, 1, true),
    ('Cuttack', 19, 1, true),
    ('Rourkela', 19, 1, true),
    -- Punjab
    ('Chandigarh', 20, 1, true),
    ('Ludhiana', 20, 1, true),
    ('Amritsar', 20, 1, true),
    ('Jalandhar', 20, 1, true),
    -- Rajasthan
    ('Jaipur', 21, 1, true),
    ('Jodhpur', 21, 1, true),
    ('Udaipur', 21, 1, true),
    ('Kota', 21, 1, true),
    -- Sikkim
    ('Gangtok', 22, 1, true),
    ('Namchi', 22, 1, true),
    ('Gyalshing', 22, 1, true),
    -- Tamil Nadu
    ('Chennai', 23, 1, true),
    ('Coimbatore', 23, 1, true),
    ('Madurai', 23, 1, true),
    ('Salem', 23, 1, true),
    -- Telangana
    ('Hyderabad', 24, 1, true),
    ('Warangal', 24, 1, true),
    ('Nizamabad', 24, 1, true),
    -- Tripura
    ('Agartala', 25, 1, true),
    ('Udaipur', 25, 1, true),
    ('Dharmanagar', 25, 1, true),
    -- Uttar Pradesh
    ('Prayagraj (Allahabad)', 26, 1, true),
    ('Lucknow', 26, 1, true),
    ('Kanpur', 26, 1, true),
    ('Varanasi', 26, 1, true),
    ('Agra', 26, 1, true),
    ('Noida', 26, 1, true),
    -- Uttarakhand
    ('Dehradun', 27, 1, true),
    ('Haridwar', 27, 1, true),
    ('Rishikesh', 27, 1, true),
    -- West Bengal
    ('Kolkata', 28, 1, true),
    ('Howrah', 28, 1, true),
    ('Durgapur', 28, 1, true),
    ('Siliguri', 28, 1, true),
    ('Asansol', 28, 1, true),
    -- Andaman and Nicobar Islands
    ('Port Blair', 29, 1, true),
    ('Havelock Island', 29, 1, true),
    -- Chandigarh
    ('Chandigarh', 30, 1, true),
    -- Dadra and Nagar Haveli and Daman and Diu
    ('Daman', 31, 1, true),
    ('Silvassa', 31, 1, true),
    ('Diu', 31, 1, true),
    -- Delhi
    ('New Delhi', 32, 1, true),
    ('North Delhi', 32, 1, true),
    ('South Delhi', 32, 1, true),
    ('East Delhi', 32, 1, true),
    -- Jammu and Kashmir
    ('Srinagar', 33, 1, true),
    ('Jammu', 33, 1, true),
    ('Anantnag', 33, 1, true),
    -- Ladakh
    ('Leh', 34, 1, true),
    ('Kargil', 34, 1, true),
    -- Lakshadweep
    ('Kavaratti', 35, 1, true),
    ('Agatti', 35, 1, true),
    -- Puducherry
    ('Puducherry', 36, 1, true),
    ('Karaikal', 36, 1, true),
    ('Mahe', 36, 1, true);

-- Languages
-- Indian official languages
INSERT INTO
    master.language (
        language_name,
        language_code,
        native_name,
        is_active
    )
VALUES
    ('Hindi', 'hi', 'हिन्दी', true),
    ('English', 'en', 'English', true),
    ('Tamil', 'ta', 'தமிழ்', true),
    ('Bengali', 'bn', 'বাংলা', true),
    ('Telugu', 'te', 'తెలుగు', true),
    ('Marathi', 'mr', 'मराठी', true),
    ('Gujarati', 'gu', 'ગુજરાતી', true),
    ('Malayalam', 'ml', 'മലയാളം', true),
    ('Kannada', 'kn', 'ಕನ್ನಡ', true),
    ('Odia', 'or', 'ଓଡ଼ିଆ', true),
    ('Punjabi', 'pa', 'ਪੰਜਾਬੀ', true),
    ('Assamese', 'as', 'অসমীয়া', true),
    ('Maithili', 'mai', 'मैथिली', true),
    ('Urdu', 'ur', 'اردو', true),
    ('Santhali', 'sat', 'ᱥᱟᱱᱛᱟᱲᱤ', true),
    ('Kashmiri', 'ks', 'कॉशुर', true),
    ('Dogri', 'doi', 'डोगरी', true),
    ('Manipuri', 'mni', 'মণিপুরী', true),
    ('Nepali', 'ne', 'नेपाली', true),
    ('Sanskrit', 'sa', 'संस्कृत', true),
    ('Konkani', 'gom', 'गोमेली', true),
    ('Sindhi', 'sd', 'سنڌي', true),
    ('Haryanvi', 'bgc', 'हरियाणवी'),
    ('Kanpuri', 'knp', 'कानपुरी'),
    ('Haryavani', 'bgc', 'हरियाणवी');

-- Platforms
-- -- Social Media
Insert into master.platform (platform_name,platform_type,platform_url,icon_url,is_active) values ('Facebook','Social','https://www.facebook.com','https://www.facebook.com/favicon.ico',true);
Insert into master.platform (platform_name,platform_type,platform_url,icon_url,is_active) values ('X','Social','https://www.x.com','https://www.x.com/favicon.ico',true);
Insert into master.platform (platform_name,platform_type,platform_url,icon_url,is_active) values ('Instagram','Social','https://www.instagram.com','https://www.instagram.com/favicon.ico',true);
Insert into master.platform (platform_name,platform_type,platform_url,icon_url,is_active) values ('Youtube','Social','https://www.youtube.com','https://www.youtube.com/favicon.ico',true);

-- -- Streaming
Insert into master.platform (platform_name,platform_type,platform_url,icon_url,is_active) values ('Spotify','Streaming','https://www.spotify.com','https://www.spotify.com/favicon.ico',true);
Insert into master.platform (platform_name,platform_type,platform_url,icon_url,is_active) values ('Gaana','Streaming','https://www.gaana.com','https://www.gaana.com/favicon.ico',true);
Insert into master.platform (platform_name,platform_type,platform_url,icon_url,is_active) values ('JioSaavn','Streaming','https://www.jiosaavn.com','https://www.jiosaavn.com/favicon.ico',true);
Insert into master.platform (platform_name,platform_type,platform_url,icon_url,is_active) values ('Wynk','Streaming','https://www.wynk.com','https://www.wynk.com/favicon.ico',true);
Insert into master.platform (platform_name,platform_type,platform_url,icon_url,is_active) values ('Apple Podcasts','Streaming','https://www.apple.com/podcasts','https://www.apple.com/favicon.ico',true);

-- Events category
-- -- Music Festivals
-- -- Cultural Events
-- -- Literary Events
-- -- Food and Drink Festivals
-- -- Sports and Fitness Events
-- -- Virtual Events

Insert into master.event_category (category_name,category_description,is_active,created_by,created_by_name) values ('Music Festivals','Music Festivals',true,1,'Super Admin');
Insert into master.event_category (category_name,category_description,is_active,created_by,created_by_name) values ('Cultural Events','Cultural Events',true,1,'Super Admin');
Insert into master.event_category (category_name,category_description,is_active,created_by,created_by_name) values ('Literary Events','Literary Events',true,1,'Super Admin');
Insert into master.event_category (category_name,category_description,is_active,created_by,created_by_name) values ('Food and Drink Festivals','Food and Drink Festivals',true,1,'Super Admin');
Insert into master.event_category (category_name,category_description,is_active,created_by,created_by_name) values ('Sports and Fitness Events','Sports and Fitness Events',true,1,'Super Admin');
Insert into master.event_category (category_name,category_description,is_active,created_by,created_by_name) values ('Virtual Events','Virtual Events',true,1,'Super Admin');

-- Talent Hunt category
-- -- Singing
-- -- Dancing
-- -- Stand-up Comedy
-- -- Spoken Word
-- -- Unique Talents
-- -- Instrumental Music
-- -- Acting
-- -- Art and Craft

Insert into master.talent_hunt_category (category_name,category_description,is_active,created_by,created_by_name) values ('Singing','Singing',true,1,'Super Admin');
Insert into master.talent_hunt_category (category_name,category_description,is_active,created_by,created_by_name) values ('Dancing','Dancing',true,1,'Super Admin');
Insert into master.talent_hunt_category (category_name,category_description,is_active,created_by,created_by_name) values ('Stand-up Comedy','Stand-up Comedy',true,1,'Super Admin');
Insert into master.talent_hunt_category (category_name,category_description,is_active,created_by,created_by_name) values ('Spoken Word','Spoken Word',true,1,'Super Admin');
Insert into master.talent_hunt_category (category_name,category_description,is_active,created_by,created_by_name) values ('Unique Talents','Unique Talents',true,1,'Super Admin');
Insert into master.talent_hunt_category (category_name,category_description,is_active,created_by,created_by_name) values ('Instrumental Music','Instrumental Music',true,1,'Super Admin');
Insert into master.talent_hunt_category (category_name,category_description,is_active,created_by,created_by_name) values ('Acting','Acting',true,1,'Super Admin');
Insert into master.talent_hunt_category (category_name,category_description,is_active,created_by,created_by_name) values ('Art and Craft','Art and Craft',true,1,'Super Admin');

-- Banner Pages
INSERT INTO master.banner_page (page_name,is_active) VALUES
	 ('Audio',true),
	 ('Video',true),
	 ('Event',true),
	 ('Talent Hunt',true),
	 ('Red Lines',true),
	 ('Home',true);



-- Genre
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Comedy','Comedy',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Action','Action',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Murder Mysteries','Murder Mysteries',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Drama','Drama',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Crime Stories','Crime Stories',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Sports','Sports',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Spirituality','Spirituality',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Horror','Horror',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Self-Improvement','Self-Improvement',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Music','Music',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Love Stories','Love Stories',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Lifestyle','Lifestyle',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Gaming','Gaming',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Regional Stories','Regional Stories',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Humor','Humor',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Pranks','Pranks',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Celebrity Interviews','Celebrity Interviews',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Event Promotions','Event Promotions',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Movie Reviews','Movie Reviews',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Behind-the-Scenes Content','Behind-the-Scenes Content',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Adventure Shows','Adventure Shows',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Inspiring Content','Inspiring Content',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Movies & OTT','Movies & OTT',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('News','News',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Information','Information',true,1,'Super Admin');
insert into master.genre (name,description,is_active,created_by,created_by_name) values ('Entertainment','Entertainment',true,1,'Super Admin');



-- CREATE TABLE "master"."genre_ranking" (
--   "id" BIGSERIAL PRIMARY KEY,
--   "genre_id" bigint,
--   "station_id" bigint,
--   "subscriber_id" bigint,
--   "rank" int NOT NULL,
--   "is_active" boolean DEFAULT true,
--   "is_deleted" boolean DEFAULT false,
--   "created_by" bigint,
--   "created_by_name" varchar(500),
--   "created_at" timestamptz DEFAULT (now()),
--   "updated_by" bigint,
--   "updated_by_name" varchar(500),
--   "updated_at" timestamptz
-- );

-- Station id 1 
-- stationId, genreId, genreName
-- 1   1	Comedy
-- 1   11	Love Stories
-- 1   2	Action
-- 1   4	Drama
-- 1   3	Murder Mysteries
-- 1   5	Crime Stories
-- 1   15	Humor
-- 1   16	Pranks
-- 1   6	Sports
-- 1   7	Spirituality
-- 1   8	Horror
-- 1   9	Self-Improvement
-- 1   10	Music
-- 1   12	Lifestyle
-- 1   13	Gaming
-- 1   14	Regional Stories
-- 1   17	Celebrity Interviews
-- 1   18	Event Promotions
-- 1   19	Movie Reviews
-- 1   20	Behind-the-Scenes Content
-- 1   21	Adventure Shows
-- 1   22	Inspiring Content
-- 1   23	Movies & OTT
-- 1   24	News
-- 1   25	Information
-- 1   26	Entertainment
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (1,1,null,1,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (11,1,null,2,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (2,1,null,3,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (4,1,null,4,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (3,1,null,5,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (5,1,null,6,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (15,1,null,7,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (16,1,null,8,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (6,1,null,9,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (7,1,null,10,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (8,1,null,11,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (9,1,null,12,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (10,1,null,13,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (12,1,null,14,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (13,1,null,15,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (14,1,null,16,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (17,1,null,17,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (18,1,null,18,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (19,1,null,19,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (20,1,null,20,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (21,1,null,21,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (22,1,null,22,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (23,1,null,23,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (24,1,null,24,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (25,1,null,25,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (26,1,null,26,true,1,'Super Admin');

-- Station id 2 
-- stationId, genreId, genreName
-- 2   3	Murder Mysteries
-- 2   5	Crime Stories
-- 2   2	Action
-- 2   4	Drama
-- 2   1	Comedy
-- 2   15	Humor
-- 2   16	Pranks
-- 2   11	Love Stories
-- 2   6	Sports
-- 2   7	Spirituality
-- 2   8	Horror
-- 2   9	Self-Improvement
-- 2   10	Music
-- 2   12	Lifestyle
-- 2   13	Gaming
-- 2   14	Regional Stories
-- 2   17	Celebrity Interviews
-- 2   18	Event Promotions
-- 2   19	Movie Reviews
-- 2   20	Behind-the-Scenes Content
-- 2   21	Adventure Shows
-- 2   22	Inspiring Content
-- 2   23	Movies & OTT
-- 2   24	News
-- 2   25	Information
-- 2   26	Entertainment

insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (3,2,null,1,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (5,2,null,2,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (2,2,null,3,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (4,2,null,4,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (1,2,null,5,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (15,2,null,6,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (16,2,null,7,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (11,2,null,8,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (6,2,null,9,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (7,2,null,10,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (8,2,null,11,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (9,2,null,12,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (10,2,null,13,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (12,2,null,14,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (13,2,null,15,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (14,2,null,16,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (17,2,null,17,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (18,2,null,18,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (19,2,null,19,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (20,2,null,20,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (21,2,null,21,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (22,2,null,22,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (23,2,null,23,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (24,2,null,24,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (25,2,null,25,true,1,'Super Admin');
insert into master.genre_ranking (genre_id,station_id,subscriber_id,rank,is_active,created_by,created_by_name) values (26,2,null,26,true,1,'Super Admin');
