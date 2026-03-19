-- 更新其他用户的头像

-- 更新用户头像（根据用户ID分配不同的头像）
UPDATE users SET avatar = 'http://localhost:8080/images/20230111141039_8dcde.thumb.400_0.jpg' WHERE id IN (SELECT id FROM (SELECT id FROM users WHERE username != 'admin' AND username != '王小美' ORDER BY id LIMIT 1 OFFSET 0) AS temp);
UPDATE users SET avatar = 'http://localhost:8080/images/202310111697011852648452.jpg' WHERE id IN (SELECT id FROM (SELECT id FROM users WHERE username != 'admin' AND username != '王小美' ORDER BY id LIMIT 1 OFFSET 1) AS temp);
UPDATE users SET avatar = 'http://localhost:8080/images/d3SJAOVpsqa89zJ.thumb.400_0.jpg' WHERE id IN (SELECT id FROM (SELECT id FROM users WHERE username != 'admin' AND username != '王小美' ORDER BY id LIMIT 1 OFFSET 2) AS temp);
UPDATE users SET avatar = 'http://localhost:8080/images/true (1).jpg' WHERE id IN (SELECT id FROM (SELECT id FROM users WHERE username != 'admin' AND username != '王小美' ORDER BY id LIMIT 1 OFFSET 3) AS temp);
UPDATE users SET avatar = 'http://localhost:8080/images/true.jpg' WHERE id IN (SELECT id FROM (SELECT id FROM users WHERE username != 'admin' AND username != '王小美' ORDER BY id LIMIT 1 OFFSET 4) AS temp);
UPDATE users SET avatar = 'http://localhost:8080/images/u=2664078285,2257336500&fm=253&gp=0.jpg' WHERE id IN (SELECT id FROM (SELECT id FROM users WHERE username != 'admin' AND username != '王小美' ORDER BY id LIMIT 1 OFFSET 5) AS temp);
UPDATE users SET avatar = 'http://localhost:8080/images/xDSQ9MGVU2GDb9g.thumb.400_0.jpg' WHERE id IN (SELECT id FROM (SELECT id FROM users WHERE username != 'admin' AND username != '王小美' ORDER BY id LIMIT 1 OFFSET 6) AS temp);
UPDATE users SET avatar = 'http://localhost:8080/images/微信图片_20260313112837.jpg' WHERE id IN (SELECT id FROM (SELECT id FROM users WHERE username != 'admin' AND username != '王小美' ORDER BY id LIMIT 1 OFFSET 7) AS temp);

-- 查看更新结果
SELECT id, username, nickname, avatar FROM users;
