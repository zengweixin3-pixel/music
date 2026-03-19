-- 修复K歌之王封面路径错误（文件名是k哥之王.jpg，不是k歌之王.jpg）

-- 更新K歌之王的封面为正确的文件名
UPDATE songs SET cover = 'http://localhost:8080/avatars/avatar/k哥之王.jpg' WHERE title = 'K歌之王';

-- 同时更新专辑封面
UPDATE albums SET cover = 'http://localhost:8080/avatars/avatar/k哥之王.jpg' WHERE title = 'K歌之王';

-- 查看更新结果
SELECT id, title, cover FROM songs WHERE title = 'K歌之王';
