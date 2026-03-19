-- 更新音频URL为musicDatasoure/qu目录
UPDATE songs SET audio_url = 'http://localhost:8080/music/七里香.mp3' WHERE title = '七里香';
UPDATE songs SET audio_url = 'http://localhost:8080/music/江南.mp3' WHERE title = '江南';
UPDATE songs SET audio_url = 'http://localhost:8080/music/稻香.mp3' WHERE title = '稻香';
UPDATE songs SET audio_url = 'http://localhost:8080/music/十年.mp3' WHERE title = '十年';
UPDATE songs SET audio_url = 'http://localhost:8080/music/晴天.mp3' WHERE title = '晴天';
UPDATE songs SET audio_url = 'http://localhost:8080/music/一千年以后.mp3' WHERE title = '一千年以后';
UPDATE songs SET audio_url = 'http://localhost:8080/music/k歌之王.mp3' WHERE title = 'K歌之王';
UPDATE songs SET audio_url = 'http://localhost:8080/music/夜曲.mp3' WHERE title = '夜曲';

-- 查看更新结果
SELECT id, title, audio_url FROM songs;