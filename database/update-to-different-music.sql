-- 使用GitHub上的真实示例音乐（每个都是不同的音乐）
UPDATE songs SET audio_url = 'https://github.com/rafaelreis-hotmart/Audio-Files/raw/master/audio1.mp3' WHERE title = '七里香';
UPDATE songs SET audio_url = 'https://github.com/rafaelreis-hotmart/Audio-Files/raw/master/audio2.mp3' WHERE title = '江南';
UPDATE songs SET audio_url = 'https://github.com/rafaelreis-hotmart/Audio-Files/raw/master/audio3.mp3' WHERE title = '稻香';
UPDATE songs SET audio_url = 'https://github.com/rafaelreis-hotmart/Audio-Files/raw/master/audio4.mp3' WHERE title = '十年';
UPDATE songs SET audio_url = 'https://github.com/rafaelreis-hotmart/Audio-Files/raw/master/audio5.mp3' WHERE title = '晴天';
UPDATE songs SET audio_url = 'https://github.com/rafaelreis-hotmart/Audio-Files/raw/master/audio6.mp3' WHERE title = '一千年以后';
UPDATE songs SET audio_url = 'https://github.com/rafaelreis-hotmart/Audio-Files/raw/master/audio7.mp3' WHERE title = 'K歌之王';
UPDATE songs SET audio_url = 'https://github.com/rafaelreis-hotmart/Audio-Files/raw/master/audio8.mp3' WHERE title = '夜曲';

-- 查看更新结果
SELECT id, title, audio_url FROM songs;