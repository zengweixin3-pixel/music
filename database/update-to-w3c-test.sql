-- 使用公开的测试音频（这些是真正可以访问的）
-- 来自W3C和其他公开的测试资源

UPDATE songs SET audio_url = 'https://www.w3schools.com/html/horse.mp3' WHERE title = '七里香';
UPDATE songs SET audio_url = 'https://www.w3schools.com/html/horse.ogg' WHERE title = '江南';
UPDATE songs SET audio_url = 'https://www.w3schools.com/html/mov_bbb.mp3' WHERE title = '稻香';
UPDATE songs SET audio_url = 'https://www.w3schools.com/html/mov_bbb.ogg' WHERE title = '十年';
UPDATE songs SET audio_url = 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3' WHERE title = '晴天';
UPDATE songs SET audio_url = 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3' WHERE title = '一千年以后';
UPDATE songs SET audio_url = 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3' WHERE title = 'K歌之王';
UPDATE songs SET audio_url = 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-4.mp3' WHERE title = '夜曲';

-- 查看更新结果
SELECT id, title, audio_url FROM songs;