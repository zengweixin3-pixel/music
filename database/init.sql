-- =============================================
-- 风吟乐馆 数据库初始化脚本
-- 执行此脚本可完成数据库的完整初始化
-- =============================================

-- 创建数据库
CREATE DATABASE IF NOT EXISTS music_cloud CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE music_cloud;

-- =============================================
-- 1. 创建表结构
-- =============================================

-- 用户表
CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    avatar VARCHAR(255),
    nickname VARCHAR(50),
    followers_count INT DEFAULT 0,
    following_count INT DEFAULT 0,
    total_listening_time BIGINT DEFAULT 0,
    created_at DATETIME,
    updated_at DATETIME
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 歌手表
CREATE TABLE IF NOT EXISTS artists (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    avatar VARCHAR(255),
    description TEXT,
    created_at DATETIME,
    updated_at DATETIME
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 专辑表
CREATE TABLE IF NOT EXISTS albums (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    cover VARCHAR(255),
    description TEXT,
    artist_id BIGINT,
    created_at DATETIME,
    updated_at DATETIME,
    FOREIGN KEY (artist_id) REFERENCES artists(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 歌曲表
CREATE TABLE IF NOT EXISTS songs (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    duration VARCHAR(10),
    audio_url VARCHAR(500),
    cover VARCHAR(500),
    lyrics TEXT,
    play_count INT DEFAULT 0,
    like_count INT DEFAULT 0,
    comment_count INT DEFAULT 0,
    artist_id BIGINT,
    album_id BIGINT,
    created_at DATETIME,
    updated_at DATETIME,
    FOREIGN KEY (artist_id) REFERENCES artists(id) ON DELETE SET NULL,
    FOREIGN KEY (album_id) REFERENCES albums(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 收藏表
CREATE TABLE IF NOT EXISTS liked_songs (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id BIGINT NOT NULL,
    song_id BIGINT NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (song_id) REFERENCES songs(id) ON DELETE CASCADE,
    UNIQUE KEY unique_user_song (user_id, song_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 评论表
CREATE TABLE IF NOT EXISTS comments (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    content TEXT NOT NULL,
    user_id BIGINT NOT NULL,
    song_id BIGINT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (song_id) REFERENCES songs(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 关注表
CREATE TABLE IF NOT EXISTS follows (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    follower_id BIGINT NOT NULL,
    following_id BIGINT NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (follower_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (following_id) REFERENCES users(id) ON DELETE CASCADE,
    UNIQUE KEY unique_follow (follower_id, following_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 消息表
CREATE TABLE IF NOT EXISTS messages (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    sender_id BIGINT NOT NULL,
    receiver_id BIGINT NOT NULL,
    content TEXT NOT NULL,
    message_type VARCHAR(20) DEFAULT 'text',
    song_id BIGINT,
    song_name VARCHAR(255),
    song_artist VARCHAR(255),
    song_cover VARCHAR(500),
    is_read BOOLEAN DEFAULT FALSE,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (sender_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (receiver_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_sender (sender_id),
    INDEX idx_receiver (receiver_id),
    INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_unicode_ci;

-- =============================================
-- 2. 插入用户数据
-- =============================================

INSERT INTO users (username, password, email, nickname, avatar, created_at, updated_at) VALUES
('admin', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iAt6Z5EH', 'admin@music.com', '管理员', 'http://localhost:8080/images/微信图片_20260313112837.jpg', NOW(), NOW()),
('王小美', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iAt6Z5EH', 'xiaomei@music.com', '小美', 'http://localhost:8080/images/微信图片_20260313112837.jpg', NOW(), NOW()),
('李明', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iAt6Z5EH', 'liming@music.com', '明哥', 'http://localhost:8080/images/20230111141039_8dcde.thumb.400_0.jpg', NOW(), NOW()),
('张三', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iAt6Z5EH', 'zhangsan@music.com', '阿三', 'http://localhost:8080/images/202310111697011852648452.jpg', NOW(), NOW()),
('李华', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iAt6Z5EH', 'lihua@music.com', '华仔', 'http://localhost:8080/images/d3SJAOVpsqa89zJ.thumb.400_0.jpg', NOW(), NOW()),
('王芳', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iAt6Z5EH', 'wangfang@music.com', '芳芳', 'http://localhost:8080/images/true (1).jpg', NOW(), NOW()),
('赵六', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iAt6Z5EH', 'zhaoliu@music.com', '六哥', 'http://localhost:8080/images/true.jpg', NOW(), NOW()),
('小红', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iAt6Z5EH', 'xiaohong@music.com', '红红', 'http://localhost:8080/images/u=2664078285,2257336500&fm=253&gp=0.jpg', NOW(), NOW());

-- =============================================
-- 3. 插入歌手数据
-- =============================================

INSERT INTO artists (name, avatar, description, created_at, updated_at) VALUES
('周杰伦', 'http://localhost:8080/artist/周杰伦.jpg', '华语流行音乐天王，代表作《晴天》《七里香》《稻香》等', NOW(), NOW()),
('林俊杰', 'http://localhost:8080/artist/林俊杰.jpg', '华语流行音乐歌手，代表作《江南》《一千年以后》等', NOW(), NOW()),
('陈奕迅', 'http://localhost:8080/artist/陈奕迅.jpg', '华语流行音乐歌手，代表作《十年》《K歌之王》等', NOW(), NOW()),
('郭顶', 'http://localhost:8080/artist/郭顶.jpg', '华语流行音乐歌手，代表作《水星记》', NOW(), NOW()),
('徐佳莹', 'http://localhost:8080/artist/徐佳莹.jpg', '华语流行音乐歌手，代表作《身骑白马》', NOW(), NOW());

-- =============================================
-- 4. 插入专辑数据
-- =============================================

INSERT INTO albums (title, cover, description, artist_id, created_at, updated_at) VALUES
('七里香', 'http://localhost:8080/avatars/avatar/七里香.jpg', '周杰伦2004年专辑', 1, NOW(), NOW()),
('江南', 'http://localhost:8080/avatars/avatar/江南.jpg', '林俊杰2004年专辑', 2, NOW(), NOW()),
('十年', 'http://localhost:8080/avatars/avatar/十年.jpg', '陈奕迅经典专辑', 3, NOW(), NOW()),
('飞行器的执行周期', 'http://localhost:8080/avatars/avatar/水星记.jpg', '郭顶2016年专辑', 4, NOW(), NOW()),
('身骑白马', 'http://localhost:8080/avatars/avatar/身骑白马.jpg', '徐佳莹经典专辑', 5, NOW(), NOW());

-- =============================================
-- 5. 插入歌曲数据
-- =============================================

INSERT INTO songs (title, duration, audio_url, cover, lyrics, play_count, like_count, comment_count, artist_id, album_id, created_at, updated_at) VALUES
('晴天', '04:29', 'http://localhost:8080/music/晴天.mp3', 'http://localhost:8080/avatars/avatar/晴天.jpg', 
'[00:00.00]故事的小黄花\n[00:03.00]从出生那年就飘着\n[00:06.00]童年的荡秋千\n[00:09.00]随记忆一直晃到现在\n[00:12.00]Re So So Si Do Si La\n[00:15.00]So La Si Si Si Si La Si La So\n[00:18.00]吹着前奏望着天空\n[00:21.00]我想起花瓣试着掉落\n[00:24.00]为你翘课的那一天\n[00:27.00]花落的那一天\n[00:30.00]教室的那一间\n[00:33.00]我怎么看不见\n[00:36.00]消失的下雨天\n[00:39.00]我好想再淋一遍\n[00:42.00]没想到失去的勇气我还留着\n[00:48.00]好想再问一遍\n[00:51.00]你会等待还是离开', 
2200, 15, 3, 1, 1, NOW(), NOW()),

('七里香', '04:59', 'http://localhost:8080/music/七里香.mp3', 'http://localhost:8080/avatars/avatar/七里香.jpg',
'[00:00.00]窗外的麻雀在电线杆上多嘴\n[00:05.00]你说这一句很有夏天的感觉\n[00:10.00]手中的铅笔在纸上来来回回\n[00:15.00]我用几行字形容你是我的谁\n[00:20.00]秋刀鱼的滋味猫跟你都想了解\n[00:25.00]初恋的香味就这样被我们寻回\n[00:30.00]那温暖的阳光像刚摘的鲜艳草莓\n[00:35.00]你说你舍不得吃掉这一种感觉',
1500, 12, 3, 1, 1, NOW(), NOW()),

('稻香', '03:43', 'http://localhost:8080/music/稻香.mp3', 'http://localhost:8080/avatars/avatar/稻香.jpg',
'[00:00.00]对这个世界如果你有太多的抱怨\n[00:05.00]跌倒了就不敢继续往前走\n[00:10.00]为什么人要这么的脆弱堕落\n[00:15.00]请你打开电视看看\n[00:18.00]多少人为生命在努力勇敢的走下去\n[00:23.00]我们是不是该知足\n[00:28.00]珍惜一切就算没有拥有',
1800, 18, 3, 1, 1, NOW(), NOW()),

('江南', '04:28', 'http://localhost:8080/music/江南.mp3', 'http://localhost:8080/avatars/avatar/江南.jpg',
'[00:00.00]风到这里就是粘\n[00:05.00]粘住过客的思念\n[00:10.00]雨到这里缠成线\n[00:15.00]缠着我们流连人世间\n[00:20.00]你在身边就是缘\n[00:25.00]缘分写在三生石上面\n[00:30.00]爱有万分之一甜\n[00:35.00]宁愿我就葬在这一天',
1200, 10, 3, 2, 2, NOW(), NOW()),

('十年', '03:52', 'http://localhost:8080/music/十年.mp3', 'http://localhost:8080/avatars/avatar/十年.jpg',
'[00:00.00]如果那两个字没有颤抖\n[00:05.00]我不会发现我难受\n[00:10.00]怎么说出口\n[00:13.00]也不过是分手\n[00:18.00]如果对于明天没有要求\n[00:23.00]牵牵手就像旅游\n[00:28.00]成千上万个门口\n[00:33.00]总有一个人要先走',
2000, 14, 3, 3, 3, NOW(), NOW()),

('一千年以后', '04:15', 'http://localhost:8080/music/一千年以后.mp3', 'http://localhost:8080/avatars/avatar/一千年以后.jpg',
'[00:00.00]因为在一千年以后\n[00:05.00]世界早已没有我\n[00:10.00]无法深情挽着你的手\n[00:15.00]浅吻着你额头\n[00:20.00]别等到一千年以后\n[00:25.00]所有人都遗忘了我\n[00:30.00]那时红色黄昏的沙漠\n[00:35.00]能有谁解开缠绕千年的寂寞',
1600, 8, 3, 2, 2, NOW(), NOW()),

('K歌之王', '04:08', 'http://localhost:8080/music/K歌之王.mp3', 'http://localhost:8080/avatars/avatar/K歌之王.jpg',
'[00:00.00]我已经相信有些人我永远不必等\n[00:05.00]所以我明白在灯火阑珊处为什么会哭\n[00:10.00]你不会相信嫁给我明天有多幸福\n[00:15.00]只想你明白我心甘情愿爱爱爱爱到要吐\n[00:20.00]那是醉生梦死才能熬成的苦',
1700, 11, 3, 3, 3, NOW(), NOW()),

('夜曲', '03:47', 'http://localhost:8080/music/夜曲.mp3', 'http://localhost:8080/avatars/avatar/夜曲.jpg',
'[00:00.00]一群嗜血的蚂蚁被腐肉所吸引\n[00:05.00]我面无表情看孤独的风景\n[00:10.00]失去你爱恨都不能说明\n[00:15.00]紧紧拥抱的痕迹变成了伤心\n[00:20.00]为你弹奏肖邦的夜曲\n[00:25.00]纪念我死去的爱情\n[00:30.00]跟夜风一样的声音心碎的很好听',
1900, 16, 3, 1, 1, NOW(), NOW()),

('水星记', '04:23', 'http://localhost:8080/music/水星记.mp3', 'http://localhost:8080/avatars/avatar/水星记.jpg',
'[00:00.00]着迷于你眼睛\n[00:05.00]银河有迹可循\n[00:10.00]穿过时间的缝隙\n[00:15.00]它依然真实地吸引我轨迹\n[00:20.00]这瞬眼的光景最亲密的距离\n[00:25.00]沿着你皮肤纹理走过曲折手臂\n[00:30.00]做个梦给你做个梦给你\n[00:35.00]还要多远才能进入你的心\n[00:40.00]还要多久才能和你接近',
500, 9, 3, 4, 4, NOW(), NOW()),

('身骑白马', '03:58', 'http://localhost:8080/music/身骑白马.mp3', 'http://localhost:8080/avatars/avatar/身骑白马.jpg',
'[00:00.00]我爱谁跨不过从来也不觉得错\n[00:05.00]自以为抓着痛就能往回忆里躲\n[00:10.00]偏执相信着受诅咒的水晶球\n[00:15.00]阻挡可能心动的理由\n[00:20.00]我身骑白马走三关\n[00:25.00]我改换素衣回中原\n[00:30.00]放下西凉没人管\n[00:35.00]我一心只想王宝钏',
400, 7, 3, 5, 5, NOW(), NOW());

-- =============================================
-- 6. 插入收藏数据
-- =============================================

INSERT INTO liked_songs (user_id, song_id, created_at) VALUES
(1, 1, NOW()), (1, 2, NOW()), (1, 5, NOW()), (1, 8, NOW()),
(2, 1, NOW()), (2, 3, NOW()), (2, 5, NOW()), (2, 7, NOW()),
(3, 2, NOW()), (3, 4, NOW()), (3, 6, NOW()),
(4, 1, NOW()), (4, 3, NOW()), (4, 5, NOW()), (4, 9, NOW()),
(5, 2, NOW()), (5, 4, NOW()), (5, 8, NOW()),
(6, 3, NOW()), (6, 5, NOW()), (6, 7, NOW()), (6, 10, NOW()),
(7, 1, NOW()), (7, 4, NOW()), (7, 6, NOW()), (7, 8, NOW()),
(8, 2, NOW()), (8, 3, NOW()), (8, 5, NOW()), (8, 9, NOW()), (8, 10, NOW());

-- =============================================
-- 7. 插入评论数据
-- =============================================

INSERT INTO comments (song_id, user_id, content, created_at, updated_at) VALUES
(1, 2, '这首歌太好听了，周杰伦永远的神！', NOW(), NOW()),
(1, 3, '每次听晴天都会想起夏天', NOW(), NOW()),
(1, 4, '经典的旋律，百听不厌', NOW(), NOW()),
(2, 1, '七里香是周杰伦最经典的歌之一', NOW(), NOW()),
(2, 5, '夏天的感觉', NOW(), NOW()),
(2, 6, '歌词写得太美了', NOW(), NOW()),
(3, 7, '稻香让我想起了童年', NOW(), NOW()),
(3, 8, '这首歌充满了正能量', NOW(), NOW()),
(3, 2, '周杰伦的歌总是这么温暖', NOW(), NOW()),
(4, 3, '陈奕迅的十年太经典了', NOW(), NOW()),
(4, 4, '每次听都会流泪', NOW(), NOW()),
(4, 5, '这首歌陪伴了我整个青春', NOW(), NOW()),
(5, 6, '林俊杰的声音太治愈了', NOW(), NOW()),
(5, 7, '江南这首歌永远听不腻', NOW(), NOW()),
(5, 8, '歌词写得真好，意境很美', NOW(), NOW()),
(6, 1, '一千年以后太好听了', NOW(), NOW()),
(6, 2, '这首歌充满了科幻感', NOW(), NOW()),
(6, 3, '歌词很有深意', NOW(), NOW()),
(7, 4, '陈奕迅的K歌之王太经典了', NOW(), NOW()),
(7, 5, '这首歌每次KTV必点', NOW(), NOW()),
(7, 6, '歌词写得太好了', NOW(), NOW()),
(8, 7, '周杰伦的夜曲太经典了', NOW(), NOW()),
(8, 8, '这首歌永远听不腻', NOW(), NOW()),
(8, 1, '夜曲是周杰伦的代表作之一', NOW(), NOW()),
(9, 2, '水星记太好听了', NOW(), NOW()),
(9, 3, '郭顶的声音很有特色', NOW(), NOW()),
(9, 4, '这首歌的旋律太美了', NOW(), NOW()),
(10, 5, '身骑白马太有特色了', NOW(), NOW()),
(10, 6, '徐佳莹的声音太治愈了', NOW(), NOW()),
(10, 7, '这首歌融合了传统元素', NOW(), NOW());

-- =============================================
-- 8. 插入关注数据
-- =============================================

INSERT INTO follows (follower_id, following_id, created_at) VALUES
(1, 2, NOW()), (1, 3, NOW()),
(2, 1, NOW()), (2, 4, NOW()),
(3, 1, NOW()), (3, 5, NOW()),
(4, 2, NOW()), (4, 6, NOW()),
(5, 1, NOW()), (5, 3, NOW()),
(6, 2, NOW()), (6, 4, NOW()),
(7, 1, NOW()), (7, 5, NOW()),
(8, 2, NOW()), (8, 3, NOW());

-- 更新用户的关注/粉丝数
UPDATE users u SET followers_count = (SELECT COUNT(*) FROM follows WHERE following_id = u.id);
UPDATE users u SET following_count = (SELECT COUNT(*) FROM follows WHERE follower_id = u.id);

-- =============================================
-- 完成
-- =============================================

SELECT '数据库初始化完成！' AS message;
SELECT COUNT(*) AS user_count FROM users;
SELECT COUNT(*) AS artist_count FROM artists;
SELECT COUNT(*) AS song_count FROM songs;
SELECT COUNT(*) AS comment_count FROM comments;
SELECT COUNT(*) AS like_count FROM liked_songs;
SELECT COUNT(*) AS follow_count FROM follows;
