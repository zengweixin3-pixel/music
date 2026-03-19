-- 更新所有热门歌曲的封面图片

-- 更新歌曲封面图片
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

-- 查看更新结果
SELECT id, title, cover FROM songs ORDER BY id;
