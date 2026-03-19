-- 为歌曲生成收藏和评论数据

-- 1. 为每首歌曲添加收藏记录（使用8个用户）
-- 歌曲1: 七里香
INSERT INTO liked_songs (user_id, song_id, created_at, updated_at) VALUES
(1, 1, NOW(), NOW()),
(2, 1, NOW(), NOW()),
(3, 1, NOW(), NOW()),
(4, 1, NOW(), NOW()),
(5, 1, NOW(), NOW());

-- 歌曲2: 江南
INSERT INTO liked_songs (user_id, song_id, created_at, updated_at) VALUES
(1, 2, NOW(), NOW()),
(2, 2, NOW(), NOW()),
(3, 2, NOW(), NOW()),
(4, 2, NOW(), NOW());

-- 歌曲3: 稻香
INSERT INTO liked_songs (user_id, song_id, created_at, updated_at) VALUES
(1, 3, NOW(), NOW()),
(2, 3, NOW(), NOW()),
(3, 3, NOW(), NOW()),
(5, 3, NOW(), NOW()),
(6, 3, NOW(), NOW());

-- 歌曲4: 十年
INSERT INTO liked_songs (user_id, song_id, created_at, updated_at) VALUES
(1, 4, NOW(), NOW()),
(2, 4, NOW(), NOW()),
(3, 4, NOW(), NOW()),
(7, 4, NOW(), NOW());

-- 歌曲5: 晴天
INSERT INTO liked_songs (user_id, song_id, created_at, updated_at) VALUES
(1, 5, NOW(), NOW()),
(2, 5, NOW(), NOW()),
(3, 5, NOW(), NOW()),
(4, 5, NOW(), NOW()),
(5, 5, NOW(), NOW()),
(6, 5, NOW(), NOW()),
(7, 5, NOW(), NOW()),
(8, 5, NOW(), NOW());

-- 歌曲6: 一千年以后
INSERT INTO liked_songs (user_id, song_id, created_at, updated_at) VALUES
(1, 6, NOW(), NOW()),
(2, 6, NOW(), NOW()),
(3, 6, NOW(), NOW());

-- 歌曲7: K歌之王
INSERT INTO liked_songs (user_id, song_id, created_at, updated_at) VALUES
(1, 7, NOW(), NOW()),
(2, 7, NOW(), NOW()),
(3, 7, NOW(), NOW()),
(4, 7, NOW(), NOW()),
(5, 7, NOW(), NOW()),
(6, 7, NOW(), NOW());

-- 歌曲8: 夜曲
INSERT INTO liked_songs (user_id, song_id, created_at, updated_at) VALUES
(1, 8, NOW(), NOW()),
(2, 8, NOW(), NOW()),
(3, 8, NOW(), NOW()),
(4, 8, NOW(), NOW()),
(5, 8, NOW(), NOW());

-- 歌曲9: 水星记
INSERT INTO liked_songs (user_id, song_id, created_at, updated_at) VALUES
(1, 9, NOW(), NOW()),
(2, 9, NOW(), NOW()),
(3, 9, NOW(), NOW()),
(4, 9, NOW(), NOW()),
(5, 9, NOW(), NOW()),
(6, 9, NOW(), NOW()),
(7, 9, NOW(), NOW());

-- 歌曲10: 身骑白马
INSERT INTO liked_songs (user_id, song_id, created_at, updated_at) VALUES
(1, 10, NOW(), NOW()),
(2, 10, NOW(), NOW()),
(3, 10, NOW(), NOW()),
(4, 10, NOW(), NOW()),
(5, 10, NOW(), NOW()),
(6, 10, NOW(), NOW()),
(7, 10, NOW(), NOW()),
(8, 10, NOW(), NOW());

-- 2. 为每首歌曲添加评论（每首歌3条评论）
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
(3, 1, '稻香让我想起了童年', NOW(), NOW()),
(3, 2, '这首歌太温暖了', NOW(), NOW()),
(3, 3, '周杰伦的稻香永远经典', NOW(), NOW());

-- 歌曲4: 十年
INSERT INTO comments (song_id, user_id, content, created_at, updated_at) VALUES
(4, 1, '陈奕迅的十年太感人了', NOW(), NOW()),
(4, 5, '每次听都想哭', NOW(), NOW()),
(4, 6, '经典中的经典', NOW(), NOW());

-- 歌曲5: 晴天
INSERT INTO comments (song_id, user_id, content, created_at, updated_at) VALUES
(5, 1, '晴天是我的青春回忆', NOW(), NOW()),
(5, 2, '这首歌永远听不够', NOW(), NOW()),
(5, 3, '周杰伦的晴天yyds', NOW(), NOW());

-- 歌曲6: 一千年以后
INSERT INTO comments (song_id, user_id, content, created_at, updated_at) VALUES
(6, 1, '林俊杰的一千年以后太好听了', NOW(), NOW()),
(6, 4, '这首歌的旋律太美了', NOW(), NOW()),
(6, 5, '经典老歌，百听不厌', NOW(), NOW());

-- 歌曲7: K歌之王
INSERT INTO comments (song_id, user_id, content, created_at, updated_at) VALUES
(7, 1, '陈奕迅的K歌之王太经典了', NOW(), NOW()),
(7, 2, '这首歌的歌词写得太好了', NOW(), NOW()),
(7, 3, 'K歌之王永远的神', NOW(), NOW());

-- 歌曲8: 夜曲
INSERT INTO comments (song_id, user_id, content, created_at, updated_at) VALUES
(8, 1, '周杰伦的夜曲太美了', NOW(), NOW()),
(8, 2, '这首歌的旋律太治愈了', NOW(), NOW()),
(8, 3, '夜曲是周杰伦的代表作', NOW(), NOW());

-- 歌曲9: 水星记
INSERT INTO comments (song_id, user_id, content, created_at, updated_at) VALUES
(9, 1, '郭顶的水星记太有感觉了', NOW(), NOW()),
(9, 2, '这首歌的歌词写得太好了', NOW(), NOW()),
(9, 3, '水星记是郭顶的代表作', NOW(), NOW());

-- 歌曲10: 身骑白马
INSERT INTO comments (song_id, user_id, content, created_at, updated_at) VALUES
(10, 1, '徐佳莹的身骑白马太经典了', NOW(), NOW()),
(10, 2, '这首歌的旋律太美了', NOW(), NOW()),
(10, 3, '身骑白马是徐佳莹的代表作', NOW(), NOW());

-- 3. 更新所有歌曲的收藏数和评论数
UPDATE songs s 
SET like_count = (
    SELECT COUNT(*) 
    FROM liked_songs 
    WHERE song_id = s.id
);

UPDATE songs s 
SET comment_count = (
    SELECT COUNT(*) 
    FROM comments 
    WHERE song_id = s.id
);

-- 查看更新结果
SELECT id, title, like_count, comment_count FROM songs ORDER BY id;
