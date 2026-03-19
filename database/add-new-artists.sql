-- 添加新歌手并修正歌曲归属

-- 1. 插入两位新歌手
INSERT INTO artists (name, avatar, description, created_at, updated_at) VALUES
('郭顶', 'http://localhost:8080/artist/郭顶.jpg', '华语流行音乐歌手，代表作《水星记》', NOW(), NOW()),
('徐佳莹', 'http://localhost:8080/artist/徐佳莹.jpg', '华语流行音乐歌手，代表作《身骑白马》', NOW(), NOW());

-- 2. 更新水星记的歌手为郭顶（假设郭顶的ID是4）
UPDATE songs SET artist_id = 4 WHERE title = '水星记';

-- 3. 更新身骑白马的歌手为徐佳莹（假设徐佳莹的ID是5）
UPDATE songs SET artist_id = 5 WHERE title = '身骑白马';

-- 4. 为水星记创建专辑（如果还没有）
INSERT INTO albums (title, cover, description, artist_id, created_at, updated_at) VALUES
('飞行器的执行周期', 'http://localhost:8080/avatars/avatar/水星记.jpg', '郭顶2016年专辑', 4, NOW(), NOW())
ON DUPLICATE KEY UPDATE cover = 'http://localhost:8080/avatars/avatar/水星记.jpg';

-- 5. 为身骑白马创建专辑（如果还没有）
INSERT INTO albums (title, cover, description, artist_id, created_at, updated_at) VALUES
('身骑白马', 'http://localhost:8080/avatars/avatar/身骑白马.jpg', '徐佳莹经典专辑', 5, NOW(), NOW())
ON DUPLICATE KEY UPDATE cover = 'http://localhost:8080/avatars/avatar/身骑白马.jpg';

-- 6. 更新水星记的专辑ID（假设新专辑ID是4）
UPDATE songs SET album_id = (SELECT id FROM albums WHERE title = '飞行器的执行周期' LIMIT 1) WHERE title = '水星记';

-- 7. 更新身骑白马的专辑ID（假设新专辑ID是5）
UPDATE songs SET album_id = (SELECT id FROM albums WHERE title = '身骑白马' LIMIT 1) WHERE title = '身骑白马';

-- 查看更新结果
SELECT s.id, s.title, s.artist_id, a.name as artist_name, s.album_id, al.title as album_title 
FROM songs s 
LEFT JOIN artists a ON s.artist_id = a.id 
LEFT JOIN albums al ON s.album_id = al.id 
WHERE s.title IN ('水星记', '身骑白马');

-- 查看所有歌手
SELECT id, name, avatar FROM artists;
