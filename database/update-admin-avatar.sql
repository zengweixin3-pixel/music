-- 更新管理员头像
UPDATE users SET avatar = '/avatars/admin.jpg' WHERE username = 'admin';

-- 验证更新
SELECT username, avatar FROM users WHERE username = 'admin';