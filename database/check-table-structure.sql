-- 检查liked_songs表结构
DESCRIBE liked_songs;

-- 检查comments表结构
DESCRIBE comments;

-- 如果表没有updated_at字段，先添加
-- ALTER TABLE liked_songs ADD COLUMN updated_at DATETIME;
-- ALTER TABLE comments ADD COLUMN updated_at DATETIME;
