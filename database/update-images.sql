-- 更新歌手和专辑的图片URL为占位符或空
UPDATE artists SET avatar = NULL;
UPDATE albums SET cover = NULL;

-- 或者使用emoji作为占位符
UPDATE artists SET avatar = '🎤' WHERE name = '周杰伦';
UPDATE artists SET avatar = '🎤' WHERE name = '林俊杰';
UPDATE artists SET avatar = '🎤' WHERE name = '陈奕迅';

UPDATE albums SET cover = '💿' WHERE title = '七里香';
UPDATE albums SET cover = '💿' WHERE title = '江南';
UPDATE albums SET cover = '💿' WHERE title = '十年';