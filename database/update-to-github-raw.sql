-- 使用GitHub raw链接（可以直接访问的音频文件）
-- 注意：这些是示例URL，实际使用时需要替换为真实存在的GitHub仓库中的音频文件

UPDATE songs SET audio_url = 'https://raw.githubusercontent.com/rafaelreis-hotmart/Audio-Files/master/audio1.mp3' WHERE title = '七里香';
UPDATE songs SET audio_url = 'https://raw.githubusercontent.com/rafaelreis-hotmart/Audio-Files/master/audio2.mp3' WHERE title = '江南';
UPDATE songs SET audio_url = 'https://raw.githubusercontent.com/rafaelreis-hotmart/Audio-Files/master/audio3.mp3' WHERE title = '稻香';
UPDATE songs SET audio_url = 'https://raw.githubusercontent.com/rafaelreis-hotmart/Audio-Files/master/audio4.mp3' WHERE title = '十年';
UPDATE songs SET audio_url = 'https://raw.githubusercontent.com/rafaelreis-hotmart/Audio-Files/master/audio5.mp3' WHERE title = '晴天';
UPDATE songs SET audio_url = 'https://raw.githubusercontent.com/rafaelreis-hotmart/Audio-Files/master/audio6.mp3' WHERE title = '一千年以后';
UPDATE songs SET audio_url = 'https://raw.githubusercontent.com/rafaelreis-hotmart/Audio-Files/master/audio7.mp3' WHERE title = 'K歌之王';
UPDATE songs SET audio_url = 'https://raw.githubusercontent.com/rafaelreis-hotmart/Audio-Files/master/audio8.mp3' WHERE title = '夜曲';

-- 查看更新结果
SELECT id, title, audio_url FROM songs;