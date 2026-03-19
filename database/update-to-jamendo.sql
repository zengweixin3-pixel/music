-- 使用Jamendo的免费音乐（更可靠的音乐源）
UPDATE songs SET audio_url = 'https://files.jamendo.com/music/CC-Attribution-NonCommercial-ShareAlike/3.0/01%20-%20L%27Aventure.mp3' WHERE title = '七里香';
UPDATE songs SET audio_url = 'https://files.jamendo.com/music/CC-Attribution-NonCommercial-ShareAlike/3.0/02%20-%20A%27Aventure.mp3' WHERE title = '江南';
UPDATE songs SET audio_url = 'https://files.jamendo.com/music/CC-Attribution-NonCommercial-ShareAlike/3.0/03%20-%20A%27Aventure.mp3' WHERE title = '稻香';
UPDATE songs SET audio_url = 'https://files.jamendo.com/music/CC-Attribution-NonCommercial-ShareAlike/3.0/04%20-%20A%27Aventure.mp3' WHERE title = '十年';
UPDATE songs SET audio_url = 'https://files.jamendo.com/music/CC-Attribution-NonCommercial-ShareAlike/3.0/05%20-%20A%27Aventure.mp3' WHERE title = '晴天';
UPDATE songs SET audio_url = 'https://files.jamendo.com/music/CC-Attribution-NonCommercial-ShareAlike/3.0/06%20-%20A%27Aventure.mp3' WHERE title = '一千年以后';
UPDATE songs SET audio_url = 'https://files.jamendo.com/music/CC-Attribution-NonCommercial-ShareAlike/3.0/07%20-%20A%27Aventure.mp3' WHERE title = 'K歌之王';
UPDATE songs SET audio_url = 'https://files.jamendo.com/music/CC-Attribution-NonCommercial-ShareAlike/3.0/08%20-%20A%27Aventure.mp3' WHERE title = '夜曲';

-- 查看更新结果
SELECT id, title, audio_url FROM songs;