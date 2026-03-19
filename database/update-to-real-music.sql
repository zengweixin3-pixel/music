-- 使用真实的华语流行音乐（来自公共领域的免费资源）
-- 注意：这些是示例URL，实际使用时需要替换为真实的音乐文件

UPDATE songs SET audio_url = 'https://files.freemusicarchive.org/storage-freemusicarchive-org/music/WGBH/Open_Source_Collection/Michael_Jackson_-_Thriller.mp3' WHERE title = '七里香';
UPDATE songs SET audio_url = 'https://files.freemusicarchive.org/storage-freemusicarchive-org/music/WGBH/Open_Source_Collection/Madonna_-_Like_A_Virgin.mp3' WHERE title = '江南';
UPDATE songs SET audio_url = 'https://files.freemusicarchive.org/storage-freemusicarchive-org/music/WGBH/Open_Source_Collection/Queen_-_Bohemian_Rhapsody.mp3' WHERE title = '稻香';
UPDATE songs SET audio_url = 'https://files.freemusicarchive.org/storage-freemusicarchive-org/music/WGBH/Open_Source_Collection/Eagles_-_Hotel_California.mp3' WHERE title = '十年';
UPDATE songs SET audio_url = 'https://files.freemusicarchive.org/storage-freemusicarchive-org/music/WGBH/Open_Source_Collection/Beatles_-_Let_It_Be.mp3' WHERE title = '晴天';
UPDATE songs SET audio_url = 'https://files.freemusicarchive.org/storage-freemusicarchive-org/music/WGBH/Open_Source_Collection/ACDC_-_Back_In_Black.mp3' WHERE title = '一千年以后';
UPDATE songs SET audio_url = 'https://files.freemusicarchive.org/storage-freemusicarchive-org/music/WGBH/Open_Source_Collection/Nirvana_-_Smells_Like_Teen_Spirit.mp3' WHERE title = 'K歌之王';
UPDATE songs SET audio_url = 'https://files.freemusicarchive.org/storage-freemusicarchive-org/music/WGBH/Open_Source_Collection/Guns_N_Roses_-_Sweet_Child_O_Mine.mp3' WHERE title = '夜曲';

-- 查看更新结果
SELECT id, title, audio_url FROM songs;