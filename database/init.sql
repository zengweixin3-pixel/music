-- 创建数据库
CREATE DATABASE IF NOT EXISTS music_cloud CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE music_cloud;

-- 用户表
CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    avatar VARCHAR(255),
    nickname VARCHAR(50),
    created_at DATETIME,
    updated_at DATETIME
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 歌手表
CREATE TABLE IF NOT EXISTS artists (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    avatar VARCHAR(255),
    description TEXT,
    created_at DATETIME,
    updated_at DATETIME
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 歌曲表
CREATE TABLE IF NOT EXISTS songs (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    duration VARCHAR(10),
    audio_url VARCHAR(500),
    cover VARCHAR(500),
    lyrics TEXT,
    play_count INT DEFAULT 0,
    artist_id BIGINT,
    album_id BIGINT,
    created_at DATETIME,
    updated_at DATETIME,
    FOREIGN KEY (artist_id) REFERENCES artists(id) ON DELETE SET NULL,
    FOREIGN KEY (album_id) REFERENCES albums(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 播放列表表
CREATE TABLE IF NOT EXISTS playlists (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    cover VARCHAR(255),
    description TEXT,
    user_id BIGINT,
    created_at DATETIME,
    updated_at DATETIME,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 播放列表歌曲关联表
CREATE TABLE IF NOT EXISTS playlist_songs (
    playlist_id BIGINT NOT NULL,
    song_id BIGINT NOT NULL,
    PRIMARY KEY (playlist_id, song_id),
    FOREIGN KEY (playlist_id) REFERENCES playlists(id) ON DELETE CASCADE,
    FOREIGN KEY (song_id) REFERENCES songs(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 插入示例数据
INSERT INTO users (username, password, email, nickname, created_at, updated_at) VALUES
('admin', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iAt6Z5EH', 'admin@music.com', '管理员', NOW(), NOW());

INSERT INTO artists (name, avatar, description, created_at, updated_at) VALUES
('周杰伦', 'https://p2.music.126.net/6y-UleORITEDbvrOLV0Q8A==/5639395138885805.jpg', '华语流行音乐天王', NOW(), NOW()),
('林俊杰', 'https://p1.music.126.net/SRSqI7zPvYh8xQz4m7pQA==/109951165647247285.jpg', '华语流行音乐歌手', NOW(), NOW()),
('陈奕迅', 'https://p1.music.126.net/6y-UleORITEDbvrOLV0Q8A==/5639395138885805.jpg', '华语流行音乐歌手', NOW(), NOW());

INSERT INTO albums (title, cover, description, artist_id, created_at, updated_at) VALUES
('七里香', 'https://p2.music.126.net/6y-UleORITEDbvrOLV0Q8A==/5639395138885805.jpg', '周杰伦2004年专辑', 1, NOW(), NOW()),
('江南', 'https://p1.music.126.net/SRSqI7zPvYh8xQz4m7pQA==/109951165647247285.jpg', '林俊杰2004年专辑', 2, NOW(), NOW()),
('十年', 'https://p1.music.126.net/6y-UleORITEDbvrOLV0Q8A==/5639395138885805.jpg', '陈奕迅经典专辑', 3, NOW(), NOW());

INSERT INTO songs (title, duration, audio_url, lyrics, play_count, artist_id, album_id, created_at, updated_at) VALUES
('七里香', '04:59', 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3', '窗外的麻雀 在电线杆上多嘴\\n你说这一句 很有夏天的感觉\\n手中的铅笔 在纸上来来回回\\n我用几行字形容你是我的谁', 1500, 1, 1, NOW(), NOW()),
('江南', '04:28', 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3', '风到这里就是粘\\n粘住过客的思念\\n雨到这里缠成线\\n缠着我们流连人世间', 1200, 2, 2, NOW(), NOW()),
('稻香', '03:43', 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3', '对这个世界如果你有太多的抱怨\\n跌倒了就不敢继续往前走\\n为什麽人要这么的脆弱 堕落', 1800, 1, 1, NOW(), NOW()),
('十年', '03:52', 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-4.mp3', '如果那两个字没有颤抖\\n我不会发现我难受\\n怎么说出口\\n也不过是分手', 2000, 3, 3, NOW(), NOW()),
('晴天', '04:29', 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-5.mp3', '故事的小黄花\\n从出生那年就飘着\\n童年的荡秋千\\n随记忆一直晃到现在', 2200, 1, 1, NOW(), NOW()),
('一千年以后', '04:15', 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-6.mp3', '因为在一千年以后\\n世界早已没有我\\n无法深情挽着你的手\\n浅吻着你额头', 1600, 2, 2, NOW(), NOW()),
('K歌之王', '04:08', 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-7.mp3', '我已经相信有些人我永远不必等\\n所以我明白在灯火阑珊处为什么会哭', 1700, 3, 3, NOW(), NOW()),
('夜曲', '03:47', 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-8.mp3', '一群嗜血的蚂蚁 被腐肉所吸引\\n我面无表情 看孤独的风景', 1900, 1, 1, NOW(), NOW());