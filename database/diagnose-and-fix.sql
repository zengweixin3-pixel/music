-- 1. 查看表结构，确认字段名
DESCRIBE songs;

-- 2. 查看当前数据，看看字段名是什么
SELECT id, title, audioUrl, audio_url FROM songs LIMIT 3;

-- 3. 如果字段名是audio_url，更新数据
UPDATE songs SET audio_url = 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3' WHERE title = '七里香';
UPDATE songs SET audio_url = 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3' WHERE title = '江南';
UPDATE songs SET audio_url = 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3' WHERE title = '稻香';
UPDATE songs SET audio_url = 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-4.mp3' WHERE title = '十年';
UPDATE songs SET audio_url = 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-5.mp3' WHERE title = '晴天';
UPDATE songs SET audio_url = 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-6.mp3' WHERE title = '一千年以后';
UPDATE songs SET audio_url = 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-7.mp3' WHERE title = 'K歌之王';
UPDATE songs SET audio_url = 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-8.mp3' WHERE title = '夜曲';

-- 4. 验证更新结果
SELECT id, title, audio_url FROM songs;