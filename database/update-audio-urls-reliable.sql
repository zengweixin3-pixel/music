-- 使用更可靠的免费音乐源
UPDATE songs SET audio_url = 'https://files.freemusicarchive.org/storage-freemusicarchive-org/music/noise-accumulations/Songs%20from%20the%20Zodiac/01.mp3' WHERE title = '七里香';
UPDATE songs SET audio_url = 'https://files.freemusicarchive.org/storage-freemusicarchive-org/music/noise-accumulations/Songs%20from%20the%20Zodiac/02.mp3' WHERE title = '江南';
UPDATE songs SET audio_url = 'https://files.freemusicarchive.org/storage-freemusicarchive-org/music/noise-accumulations/Songs%20from%20the%20Zodiac/03.mp3' WHERE title = '稻香';
UPDATE songs SET audio_url = 'https://files.freemusicarchive.org/storage-freemusicarchive-org/music/noise-accumulations/Songs%20from%20the%20Zodiac/04.mp3' WHERE title = '十年';
UPDATE songs SET audio_url = 'https://files.freemusicarchive.org/storage-freemusicarchive-org/music/noise-accumulations/Songs%20from%20the%20Zodiac/05.mp3' WHERE title = '晴天';
UPDATE songs SET audio_url = 'https://files.freemusicarchive.org/storage-freemusicarchive-org/music/noise-accumulations/Songs%20from%20the%20Zodiac/06.mp3' WHERE title = '一千年以后';
UPDATE songs SET audio_url = 'https://files.freemusicarchive.org/storage-freemusicarchive-org/music/noise-accumulations/Songs%20from%20the%20Zodiac/07.mp3' WHERE title = 'K歌之王';
UPDATE songs SET audio_url = 'https://files.freemusicarchive.org/storage-freemusicarchive-org/music/noise-accumulations/Songs%20from%20the%20Zodiac/08.mp3' WHERE title = '夜曲';

-- 或者使用GitHub上的免费音频
UPDATE songs SET audio_url = 'https://github.com/rafaelreis-hotmart/Audio-Files/raw/master/sample.mp3' WHERE title = '七里香';
UPDATE songs SET audio_url = 'https://github.com/rafaelreis-hotmart/Audio-Files/raw/master/sample2.mp3' WHERE title = '江南';
UPDATE songs SET audio_url = 'https://github.com/rafaelreis-hotmart/Audio-Files/raw/master/sample3.mp3' WHERE title = '稻香';
UPDATE songs SET audio_url = 'https://github.com/rafaelreis-hotmart/Audio-Files/raw/master/sample4.mp3' WHERE title = '十年';
UPDATE songs SET audio_url = 'https://github.com/rafaelreis-hotmart/Audio-Files/raw/master/sample5.mp3' WHERE title = '晴天';
UPDATE songs SET audio_url = 'https://github.com/rafaelreis-hotmart/Audio-Files/raw/master/sample6.mp3' WHERE title = '一千年以后';
UPDATE songs SET audio_url = 'https://github.com/rafaelreis-hotmart/Audio-Files/raw/master/sample7.mp3' WHERE title = 'K歌之王';
UPDATE songs SET audio_url = 'https://github.com/rafaelreis-hotmart/Audio-Files/raw/master/sample8.mp3' WHERE title = '夜曲';

-- 查看更新结果
SELECT title, audio_url FROM songs;