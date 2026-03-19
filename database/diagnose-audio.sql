-- 诊断音频问题
-- 1. 查看表结构
DESCRIBE songs;

-- 2. 查看所有歌曲的音频URL
SELECT id, title, audio_url FROM songs;

-- 3. 检查是否有重复的URL
SELECT audio_url, COUNT(*) as count FROM songs GROUP BY audio_url;

-- 4. 更新为可靠的测试音频（每个歌曲不同的音频）
UPDATE songs SET audio_url = 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3' WHERE id = 1;
UPDATE songs SET audio_url = 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3' WHERE id = 2;
UPDATE songs SET audio_url = 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3' WHERE id = 3;
UPDATE songs SET audio_url = 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-4.mp3' WHERE id = 4;
UPDATE songs SET audio_url = 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-5.mp3' WHERE id = 5;
UPDATE songs SET audio_url = 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-6.mp3' WHERE id = 6;
UPDATE songs SET audio_url = 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-7.mp3' WHERE id = 7;
UPDATE songs SET audio_url = 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-8.mp3' WHERE id = 8;

-- 5. 验证更新
SELECT id, title, audio_url FROM songs;