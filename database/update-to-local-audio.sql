-- 使用本地音频文件（最可靠的方案）
-- 注意：需要将音频文件放到 backend/src/main/resources/static/music/ 目录下

UPDATE songs SET audio_url = 'http://localhost:8080/music/song1.mp3' WHERE title = '七里香';
UPDATE songs SET audio_url = 'http://localhost:8080/music/song2.mp3' WHERE title = '江南';
UPDATE songs SET audio_url = 'http://localhost:8080/music/song3.mp3' WHERE title = '稻香';
UPDATE songs SET audio_url = 'http://localhost:8080/music/song4.mp3' WHERE title = '十年';
UPDATE songs SET audio_url = 'http://localhost:8080/music/song5.mp3' WHERE title = '晴天';
UPDATE songs SET audio_url = 'http://localhost:8080/music/song6.mp3' WHERE title = '一千年以后';
UPDATE songs SET audio_url = 'http://localhost:8080/music/song7.mp3' WHERE title = 'K歌之王';
UPDATE songs SET audio_url = 'http://localhost:8080/music/song8.mp3' WHERE title = '夜曲';

-- 查看更新结果
SELECT id, title, audio_url FROM songs;