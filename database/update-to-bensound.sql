-- 使用可靠的CDN音频源（每个都是不同的音乐）
-- 这些是来自Bensound的免费音乐（用于演示目的）

UPDATE songs SET audio_url = 'https://www.bensound.com/bensound-music/bensound-ukulele.mp3' WHERE title = '七里香';
UPDATE songs SET audio_url = 'https://www.bensound.com/bensound-music/bensound-summer.mp3' WHERE title = '江南';
UPDATE songs SET audio_url = 'https://www.bensound.com/bensound-music/bensound-sunny.mp3' WHERE title = '稻香';
UPDATE songs SET audio_url = 'https://www.bensound.com/bensound-music/bensound-tenderness.mp3' WHERE title = '十年';
UPDATE songs SET audio_url = 'https://www.bensound.com/bensound-music/bensound-betterdays.mp3' WHERE title = '晴天';
UPDATE songs SET audio_url = 'https://www.bensound.com/bensound-music/bensound-happyrock.mp3' WHERE title = '一千年以后';
UPDATE songs SET audio_url = 'https://www.bensound.com/bensound-music/bensound-funnysong.mp3' WHERE title = 'K歌之王';
UPDATE songs SET audio_url = 'https://www.bensound.com/bensound-music/bensound-jazzcomedy.mp3' WHERE title = '夜曲';

-- 查看更新结果
SELECT id, title, audio_url FROM songs;