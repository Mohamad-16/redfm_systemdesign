-- Insert default roles
INSERT INTO role (role_name, description) VALUES
('Creator', 'Can publish all content types'),
('Publisher', 'Can add and edit all content types'),
('Analyst', 'Read-only access to all data');

-- Insert permission groups
INSERT INTO permission_group (group_name, display_order) VALUES
('Audio Content', 1),
('Video Content', 2),
('Banners', 3),
('Events', 4),
('Polls', 5),
('Talent Hunt', 6),
('RedLines', 7),
('Shows', 8),
('Live Chat', 9);
-- Insert permissions
INSERT INTO permission (group_id, permission_id, display_name, description, display_order) VALUES
-- Audio permissions
((SELECT id FROM permission_group WHERE group_name = 'Audio Content'), 
 'audio.add', 'Add/Edit Audio', 'Can add new audio content and edit existing ones', 1),
((SELECT id FROM permission_group WHERE group_name = 'Audio Content'), 
 'audio.publish', 'Publish Audio', 'Can publish or unpublish audio content', 2),

-- Video permissions
((SELECT id FROM permission_group WHERE group_name = 'Video Content'), 
 'video.add', 'Add/Edit Video', 'Can add new video content and edit existing ones', 1),
((SELECT id FROM permission_group WHERE group_name = 'Video Content'), 
 'video.publish', 'Publish Video', 'Can publish or unpublish video content', 2),

-- Banner permissions
((SELECT id FROM permission_group WHERE group_name = 'Banners'), 
 'banner.add', 'Add/Edit Banners', 'Can add new banners and edit existing ones', 1),
((SELECT id FROM permission_group WHERE group_name = 'Banners'), 
 'banner.publish', 'Publish Banners', 'Can publish or unpublish banners', 2),

-- Event permissions
((SELECT id FROM permission_group WHERE group_name = 'Events'), 
 'event.add', 'Add/Edit Events', 'Can add new events and edit existing ones', 1),
((SELECT id FROM permission_group WHERE group_name = 'Events'), 
 'event.publish', 'Publish Events', 'Can publish or unpublish events', 2),

-- Poll permissions
((SELECT id FROM permission_group WHERE group_name = 'Polls'), 
 'poll.add', 'Add/Edit Polls', 'Can add new polls and edit existing ones', 1),
((SELECT id FROM permission_group WHERE group_name = 'Polls'), 
 'poll.publish', 'Publish Polls', 'Can publish or unpublish polls', 2);

-- Insert default role permissions for Publisher (publish permissions)
INSERT INTO role_permission (role_id, permission_id)
SELECT r.id, p.id
FROM role r
CROSS JOIN permission p
WHERE r.role_name = 'Publisher'
AND p.permission_id LIKE '%.publish';

-- Insert default role permissions for Creator (add permissions)
INSERT INTO role_permission (role_id, permission_id)
SELECT r.id, p.id
FROM role r
CROSS JOIN permission p
WHERE r.role_name = 'Creator'
AND p.permission_id LIKE '%.add';