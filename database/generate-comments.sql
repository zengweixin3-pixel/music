-- 为每首歌曲生成评论（每首歌曲3条评论，从8个用户中随机选择）

-- 首先查看所有歌曲
SELECT id, title FROM songs;

-- 查看所有用户
SELECT id, username, nickname FROM users;

-- 为每首歌曲生成3条评论
-- 假设歌曲ID从1开始，用户ID从1到8

-- 歌曲1: 七里香
INSERT INTO comments (song_id, user_id, content, created_at, updated_at) VALUES
(1, 2, '这首歌太好听了，周杰伦永远的神！', NOW(), NOW()),
(1, 3, '每次听七里香都会想起夏天', NOW(), NOW()),
(1, 4, '经典的旋律，百听不厌', NOW(), NOW());

-- 歌曲2: 江南
INSERT INTO comments (song_id, user_id, content, created_at, updated_at) VALUES
(2, 1, '林俊杰的声音太治愈了', NOW(), NOW()),
(2, 5, '江南这首歌永远听不腻', NOW(), NOW()),
(2, 6, '歌词写得真好，意境很美', NOW(), NOW());

-- 歌曲3: 稻香
INSERT INTO comments (song_id, user_id, content, created_at, updated_at) VALUES
(3, 7, '稻香让我想起了童年', NOW(), NOW()),
(3, 8, '这首歌充满了正能量', NOW(), NOW()),
(3, 2, '周杰伦的歌总是这么温暖', NOW(), NOW());

-- 歌曲4: 十年
INSERT INTO comments (song_id, user_id, content, created_at, updated_at) VALUES
(4, 3, '陈奕迅的十年太经典了', NOW(), NOW()),
(4, 4, '每次听都会流泪', NOW(), NOW()),
(4, 5, '这首歌陪伴了我整个青春', NOW(), NOW());

-- 歌曲5: 晴天
INSERT INTO comments (song_id, user_id, content, created_at, updated_at) VALUES
(5, 6, '晴天是周杰伦最棒的歌之一', NOW(), NOW()),
(5, 7, '旋律优美，歌词动人', NOW(), NOW()),
(5, 8, '这首歌永远听不腻', NOW(), NOW());

-- 歌曲6: 一千年以后
INSERT INTO comments (song_id, user_id, content, created_at, updated_at) VALUES
(6, 1, '林俊杰的一千年以后太好听了', NOW(), NOW()),
(6, 2, '这首歌充满了科幻感', NOW(), NOW()),
(6, 3, '歌词很有深意', NOW(), NOW());

-- 歌曲7: K歌之王
INSERT INTO comments (song_id, user_id, content, created_at, updated_at) VALUES
(7, 4, '陈奕迅的K歌之王太经典了', NOW(), NOW()),
(7, 5, '这首歌每次KTV必点', NOW(), NOW()),
(7, 6, '歌词写得太好了', NOW(), NOW());

-- 歌曲8: 夜曲
INSERT INTO comments (song_id, user_id, content, created_at, updated_at) VALUES
(8, 7, '周杰伦的夜曲太经典了', NOW(), NOW()),
(8, 8, '这首歌永远听不腻', NOW(), NOW()),
(8, 1, '夜曲是周杰伦的代表作之一', NOW(), NOW());

-- 歌曲9: 水星记
INSERT INTO comments (song_id, user_id, content, created_at, updated_at) VALUES
(9, 2, '水星记太好听了', NOW(), NOW()),
(9, 3, '郭顶的声音很有特色', NOW(), NOW()),
(9, 4, '这首歌的旋律太美了', NOW(), NOW());

-- 歌曲10: 身骑白马
INSERT INTO comments (song_id, user_id, content, created_at, updated_at) VALUES
(10, 5, '身骑白马太有特色了', NOW(), NOW()),
(10, 6, '徐佳莹的声音太治愈了', NOW(), NOW()),
(10, 7, '这首歌融合了传统元素', NOW(), NOW());

-- 查看生成的评论
SELECT c.id, s.title as song_title, u.username as user_name, c.content, c.created_at 
FROM comments c 
JOIN songs s ON c.song_id = s.id 
JOIN users u ON c.user_id = u.id 
ORDER BY c.id DESC;
