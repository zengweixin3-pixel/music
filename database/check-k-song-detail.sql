-- 详细检查K歌之王的封面数据

-- 查看K歌之王的完整信息
SELECT 
    id, 
    title, 
    cover, 
    album_id,
    artist_id 
FROM songs 
WHERE title = 'K歌之王';

-- 查看所有歌曲的封面，特别关注K歌之王
SELECT 
    id, 
    title, 
    cover,
    CASE 
        WHEN cover IS NULL THEN '空值'
        WHEN cover = '' THEN '空字符串'
        WHEN cover LIKE '%music.126.net%' THEN '网易云链接'
        ELSE '本地链接'
    END as cover_type
FROM songs 
ORDER BY id;
