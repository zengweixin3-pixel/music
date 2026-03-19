-- 使用Wikimedia Commons的不同音频文件（每个都是不同的真实音乐）
UPDATE songs SET audio_url = 'https://upload.wikimedia.org/wikipedia/commons/e/e8/Tetris_theme.ogg' WHERE title = '七里香';
UPDATE songs SET audio_url = 'https://upload.wikimedia.org/wikipedia/commons/6/6e/Moonlight_Sonata_1st_movement.ogg' WHERE title = '江南';
UPDATE songs SET audio_url = 'https://upload.wikimedia.org/wikipedia/commons/2/22/Fur_Elise.ogg' WHERE title = '稻香';
UPDATE songs SET audio_url = 'https://upload.wikimedia.org/wikipedia/commons/c/c8/Example.ogg' WHERE title = '十年';
UPDATE songs SET audio_url = 'https://upload.wikimedia.org/wikipedia/commons/3/3c/Symphony_No._5_in_C_minor%2C_Op._67.ogg' WHERE title = '晴天';
UPDATE songs SET audio_url = 'https://upload.wikimedia.org/wikipedia/commons/7/7e/Ride_of_the_Valkyries.ogg' WHERE title = '一千年以后';
UPDATE songs SET audio_url = 'https://upload.wikimedia.org/wikipedia/commons/a/a3/Canon_in_D_Major.ogg' WHERE title = 'K歌之王';
UPDATE songs SET audio_url = 'https://upload.wikimedia.org/wikipedia/commons/9/91/Blue_Danube.ogg' WHERE title = '夜曲';

-- 查看更新结果
SELECT id, title, audio_url FROM songs;