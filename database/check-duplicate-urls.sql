-- 检查当前所有歌曲的音频URL
SELECT id, title, audio_url FROM songs;

-- 检查是否有重复的URL
SELECT audio_url, COUNT(*) as count, GROUP_CONCAT(title SEPARATOR ', ') as songs FROM songs GROUP BY audio_url;