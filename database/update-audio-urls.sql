-- 更新所有歌曲的音频URL为更可靠的源
UPDATE songs SET audio_url = 'https://www2.cs.uic.edu.hk/~hklee/coms261/songs/01.mp3' WHERE title = '七里香';
UPDATE songs SET audio_url = 'https://www2.cs.uic.edu.hk/~hklee/coms261/songs/02.mp3' WHERE title = '江南';
UPDATE songs SET audio_url = 'https://www2.cs.uic.edu.hk/~hklee/coms261/songs/03.mp3' WHERE title = '稻香';
UPDATE songs SET audio_url = 'https://www2.cs.uic.edu.hk/~hklee/coms261/songs/04.mp3' WHERE title = '十年';
UPDATE songs SET audio_url = 'https://www2.cs.uic.edu.hk/~hklee/coms261/songs/05.mp3' WHERE title = '晴天';
UPDATE songs SET audio_url = 'https://www2.cs.uic.edu.hk/~hklee/coms261/songs/06.mp3' WHERE title = '一千年以后';
UPDATE songs SET audio_url = 'https://www2.cs.uic.edu.hk/~hklee/coms261/songs/07.mp3' WHERE title = 'K歌之王';
UPDATE songs SET audio_url = 'https://www2.cs.uic.edu.hk/~hklee/coms261/songs/08.mp3' WHERE title = '夜曲';

-- 查看更新结果
SELECT title, audio_url FROM songs;