-- 修改lyrics列类型为LONGTEXT以支持更长的歌词
ALTER TABLE songs MODIFY COLUMN lyrics LONGTEXT;

-- 验证修改
DESCRIBE songs;