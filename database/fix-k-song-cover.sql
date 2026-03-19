-- 检查并修复K歌之王的封面问题

-- 查看K歌之王的封面信息
SELECT id, title, cover, album_id FROM songs WHERE title = 'K歌之王';

-- 如果K歌之王的cover字段为空或包含music.126.net，更新为本地图片
UPDATE songs SET cover = 'http://localhost:8080/avatars/avatar/k歌之王.jpg' 
WHERE title = 'K歌之王' AND (cover IS NULL OR cover = '' OR cover LIKE '%music.126.net%');

-- 查看所有歌曲的封面信息，确保都已更新
SELECT id, title, cover FROM songs ORDER BY id;
