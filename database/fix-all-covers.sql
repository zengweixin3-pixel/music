-- 完整修复：更新所有歌曲和专辑的封面图片

-- 1. 更新所有歌曲的封面图片（确保首页显示）
UPDATE songs SET cover = 'http://localhost:8080/avatars/avatar/七里香.jpg' WHERE title = '七里香';
UPDATE songs SET cover = 'http://localhost:8080/avatars/avatar/江南.jpg' WHERE title = '江南';
UPDATE songs SET cover = 'http://localhost:8080/avatars/avatar/稻香.jpg' WHERE title = '稻香';
UPDATE songs SET cover = 'http://localhost:8080/avatars/avatar/十年.jpg' WHERE title = '十年';
UPDATE songs SET cover = 'http://localhost:8080/avatars/avatar/晴天.jpg' WHERE title = '晴天';
UPDATE songs SET cover = 'http://localhost:8080/avatars/avatar/一千年以后.jpg' WHERE title = '一千年以后';
UPDATE songs SET cover = 'http://localhost:8080/avatars/avatar/k歌之王.jpg' WHERE title = 'K歌之王';
UPDATE songs SET cover = 'http://localhost:8080/avatars/avatar/夜曲.jpg' WHERE title = '夜曲';
UPDATE songs SET cover = 'http://localhost:8080/avatars/avatar/水星记.jpg' WHERE title = '水星记';
UPDATE songs SET cover = 'http://localhost:8080/avatars/avatar/身骑白马.jpg' WHERE title = '身骑白马';

-- 2. 更新所有专辑的封面图片（确保详情页显示）
UPDATE albums SET cover = 'http://localhost:8080/avatars/avatar/七里香.jpg' WHERE title = '七里香';
UPDATE albums SET cover = 'http://localhost:8080/avatars/avatar/江南.jpg' WHERE title = '江南';
UPDATE albums SET cover = 'http://localhost:8080/avatars/avatar/稻香.jpg' WHERE title = '稻香';
UPDATE albums SET cover = 'http://localhost:8080/avatars/avatar/十年.jpg' WHERE title = '十年';
UPDATE albums SET cover = 'http://localhost:8080/avatars/avatar/晴天.jpg' WHERE title = '晴天';
UPDATE albums SET cover = 'http://localhost:8080/avatars/avatar/一千年以后.jpg' WHERE title = '一千年以后';
UPDATE albums SET cover = 'http://localhost:8080/avatars/avatar/k歌之王.jpg' WHERE title = 'K歌之王';
UPDATE albums SET cover = 'http://localhost:8080/avatars/avatar/夜曲.jpg' WHERE title = '夜曲';
UPDATE albums SET cover = 'http://localhost:8080/avatars/avatar/水星记.jpg' WHERE title = '水星记';
UPDATE albums SET cover = 'http://localhost:8080/avatars/avatar/身骑白马.jpg' WHERE title = '身骑白马';

-- 3. 查看更新结果
SELECT '歌曲封面:' as type, id, title, cover FROM songs 
UNION ALL
SELECT '专辑封面:' as type, id, title, cover FROM albums 
ORDER BY type, id;
