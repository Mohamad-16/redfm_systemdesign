-- Insert default roles
INSERT INTO station.role (role_name, description) VALUES
('Creator', 'Can publish all content types'),
('Publisher', 'Can add and edit all content types'),
('Analyst', 'Read-only access to all data');

-- Insert permission groups
INSERT INTO station.permission_group (group_name, display_order) VALUES
('RJs',1), -- RJs - view,add, publish
('Audio Content', 2),-- Audio - view,add, publish
('Video Content', 3),-- Video - view,add, publish
('Banners', 4),-- Banners - view,add, publish
('Events', 5),-- Events - view,add, publish
('Polls', 6),-- Polls - view,add, publish
('Talent Hunt', 7),-- Talent Hunt - view,add, publish
('RedLines', 8),-- RedLines - view,add, publish
('Shows', 9),-- Shows - view,add, publish
('Live Chat', 10),-- Live Chat - view,add, publish

('Request - Contact Us', 11),-- Contact Us - view
('Request - Career', 12),-- Career - view
('Request - Let''s Collab', 13),-- Let''s Collab - view
('Request - Studio Visit', 14),-- Studio Visit - view
('Subscriber', 15);-- Subscriber - view

('Instagram', 16),-- Instagram - view,add, publish

-- Insert permissions
INSERT INTO station.permission (group_id, permission_id, display_name, description, display_order) VALUES
-- RJ permissions
((SELECT id FROM station.permission_group WHERE group_name = 'RJs'), 
 'rj.view', 'View RJs', 'Can view RJ content', 0),
((SELECT id FROM station.permission_group WHERE group_name = 'RJs'), 
 'rj.add', 'Add/Edit RJs', 'Can add new RJs and edit existing ones', 1),
((SELECT id FROM station.permission_group WHERE group_name = 'RJs'), 
 'rj.publish', 'Publish RJs', 'Can publish or unpublish RJs', 2),

-- Audio permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Audio Content'), 
 'audio.view', 'View Audio', 'Can view audio content', 0),
((SELECT id FROM station.permission_group WHERE group_name = 'Audio Content'), 
 'audio.add', 'Add/Edit Audio', 'Can add new audio content and edit existing ones', 1),
((SELECT id FROM station.permission_group WHERE group_name = 'Audio Content'), 
 'audio.publish', 'Publish Audio', 'Can publish or unpublish audio content', 2),

-- Video permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Video Content'), 
 'video.view', 'View Video', 'Can view video content', 0),
((SELECT id FROM station.permission_group WHERE group_name = 'Video Content'), 
 'video.add', 'Add/Edit Video', 'Can add new video content and edit existing ones', 1),
((SELECT id FROM station.permission_group WHERE group_name = 'Video Content'), 
 'video.publish', 'Publish Video', 'Can publish or unpublish video content', 2),

-- Banner permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Banners'), 
 'banner.view', 'View Banners', 'Can view banner content', 0),
((SELECT id FROM station.permission_group WHERE group_name = 'Banners'), 
 'banner.add', 'Add/Edit Banners', 'Can add new banners and edit existing ones', 1),
((SELECT id FROM station.permission_group WHERE group_name = 'Banners'), 
 'banner.publish', 'Publish Banners', 'Can publish or unpublish banners', 2),

-- Event permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Events'), 
 'event.view', 'View Events', 'Can view event content', 0),
((SELECT id FROM station.permission_group WHERE group_name = 'Events'), 
 'event.add', 'Add/Edit Events', 'Can add new events and edit existing ones', 1),
((SELECT id FROM station.permission_group WHERE group_name = 'Events'), 
 'event.publish', 'Publish Events', 'Can publish or unpublish events', 2),

-- Poll permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Polls'), 
 'poll.view', 'View Polls', 'Can view poll content', 0),
((SELECT id FROM station.permission_group WHERE group_name = 'Polls'), 
 'poll.add', 'Add/Edit Polls', 'Can add new polls and edit existing ones', 1),
((SELECT id FROM station.permission_group WHERE group_name = 'Polls'), 
 'poll.publish', 'Publish Polls', 'Can publish or unpublish polls', 2),

-- Talent Hunt permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Talent Hunt'), 
 'talent_hunt.view', 'View Talent Hunts', 'Can view talent hunt content', 0),
((SELECT id FROM station.permission_group WHERE group_name = 'Talent Hunt'), 
 'talent_hunt.add', 'Add/Edit Talent Hunts', 'Can add new talent hunts and edit existing ones', 1),
((SELECT id FROM station.permission_group WHERE group_name = 'Talent Hunt'), 
 'talent_hunt.publish', 'Publish Talent Hunts', 'Can publish or unpublish talent hunts', 2),

-- RedLines permissions
((SELECT id FROM station.permission_group WHERE group_name = 'RedLines'), 
 'redlines.view', 'View RedLines', 'Can view redlines', 0),
((SELECT id FROM station.permission_group WHERE group_name = 'RedLines'), 
 'redlines.add', 'Add/Edit RedLines', 'Can add new redlines and edit existing ones', 1),
((SELECT id FROM station.permission_group WHERE group_name = 'RedLines'), 
 'redlines.publish', 'Publish RedLines', 'Can publish or unpublish redlines', 2),

-- Show permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Shows'), 
 'show.view', 'View Shows', 'Can view show content', 0),
((SELECT id FROM station.permission_group WHERE group_name = 'Shows'), 
 'show.add', 'Add/Edit Shows', 'Can add new shows and edit existing ones', 1),
((SELECT id FROM station.permission_group WHERE group_name = 'Shows'), 
 'show.publish', 'Publish Shows', 'Can publish or unpublish shows', 2),

-- Live Chat permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Live Chat'), 
 'live_chat.view', 'View Live Chats', 'Can view live chat content', 0),
((SELECT id FROM station.permission_group WHERE group_name = 'Live Chat'), 
 'live_chat.add', 'Add/Edit Live Chats', 'Can add new live chats and edit existing ones', 1),
((SELECT id FROM station.permission_group WHERE group_name = 'Live Chat'), 
 'live_chat.publish', 'Publish Live Chats', 'Can publish or unpublish live chats', 2),

-- Instagram permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Instagram'), 
 'instagram.view', 'View Instagram', 'Can view instagram content', 0),
((SELECT id FROM station.permission_group WHERE group_name = 'Instagram'), 
 'instagram.add', 'Add/Edit Instagram', 'Can add new instagram content and edit existing ones', 1),
((SELECT id FROM station.permission_group WHERE group_name = 'Instagram'), 
 'instagram.publish', 'Publish Instagram', 'Can publish or unpublish instagram content', 2),

-- Contact Us permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Contact Us'), 
 'contact_us.view', 'View Contact Us', 'Can view contact us content', 0),

-- Career permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Career'), 
 'career.view', 'View Career', 'Can view career content', 0),

-- Let's Collab permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Let''s Collab'), 
 'lets_collab.view', 'View Let''s Collab', 'Can view Let''s Collab content', 0),

-- Studio Visit permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Studio Visit'), 
 'studio_visit.view', 'View Studio Visit', 'Can view studio visit content', 0),

 -- Subscriber permissions
((SELECT id FROM station.permission_group WHERE group_name = 'Subscriber'), 
 'subscriber.view', 'View Subscriber', 'Can view subscriber List', 0);

-- Insert default role permissions for Publisher (publish permissions)
INSERT INTO station.role_permission (role_id, permission_id)
SELECT r.id, p.id
FROM station.role r
CROSS JOIN station.permission p
WHERE r.role_name = 'Publisher'
AND (p.permission_id LIKE '%.publish' or p.permission_id LIKE '%.add' or p.permission_id LIKE '%.view');


-- Insert default role permissions for Creator (add permissions)
INSERT INTO station.role_permission (role_id, permission_id)
SELECT r.id, p.id
FROM station.role r
CROSS JOIN station.permission p
WHERE r.role_name = 'Creator'
AND (p.permission_id LIKE '%.add' or p.permission_id LIKE '%.view');   


-- Insert default role permissions for Analyst (view permissions)
INSERT INTO station.role_permission (role_id, permission_id)
SELECT r.id, p.id
FROM station.role r
CROSS JOIN station.permission p
WHERE r.role_name = 'Analyst'
AND p.permission_id LIKE '%.view';
