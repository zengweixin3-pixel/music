-- 测试：直接查看K歌之王当前的cover值
SELECT id, title, cover FROM songs WHERE title = 'K歌之王';

-- 如果上面的查询显示cover已正确，尝试使用URL编码的方式
-- 先更新为URL编码的版本（如果需要）
-- UPDATE songs SET cover = 'http://localhost:8080/avatars/avatar/k%E5%93%E5%AD%8B%E4%B9%E7%8E%E7%8E%8B.jpg' WHERE title = 'K歌之王';

-- 或者检查是否是文件名大小写问题
-- UPDATE songs SET cover = 'http://localhost:8080/avatars/avatar/K哥之王.jpg' WHERE title = 'K歌之王';
