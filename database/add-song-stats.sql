-- 为songs表添加收藏数和评论数字段

ALTER TABLE songs ADD COLUMN like_count INT DEFAULT 0 COMMENT '收藏人数';
ALTER TABLE songs ADD COLUMN comment_count INT DEFAULT 0 COMMENT '评论数量';

-- 更新现有歌曲的收藏数（从liked_songs表统计）
UPDATE songs s 
SET like_count = (
    SELECT COUNT(*) 
    FROM liked_songs 
    WHERE song_id = s.id
);

-- 更新现有歌曲的评论数（从comments表统计）
UPDATE songs s 
SET comment_count = (
    SELECT COUNT(*) 
    FROM comments 
    WHERE song_id = s.id
);

-- 查看更新结果
SELECT id, title, like_count, comment_count FROM songs ORDER BY id;
