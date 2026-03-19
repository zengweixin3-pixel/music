INSERT INTO comments (content, user_id, song_id, created_at) VALUES
('这首歌太好听了！循环播放中...', 1, (SELECT id FROM songs LIMIT 1), NOW() - INTERVAL 2 DAY),
('歌词写得很美，每次听都有不同的感受', 1, (SELECT id FROM songs LIMIT 1), NOW() - INTERVAL 1 DAY),
('强烈推荐给所有朋友！', 1, (SELECT id FROM songs LIMIT 1 OFFSET 1), NOW() - INTERVAL 3 HOUR),
('这首歌陪伴我度过了很多难忘的时刻', 1, (SELECT id FROM songs LIMIT 1 OFFSET 1), NOW() - INTERVAL 5 HOUR),
('旋律太棒了，已经收藏', 1, (SELECT id FROM songs LIMIT 1 OFFSET 2), NOW() - INTERVAL 1 DAY),
('每次听都会想起那段美好的回忆', 1, (SELECT id FROM songs LIMIT 1 OFFSET 2), NOW() - INTERVAL 2 DAY),
('歌手的声音太有感染力了', 1, (SELECT id FROM songs LIMIT 1 OFFSET 3), NOW() - INTERVAL 4 HOUR),
('这首歌的编曲真的很用心', 1, (SELECT id FROM songs LIMIT 1 OFFSET 3), NOW() - INTERVAL 6 HOUR),
('单曲循环一整天都不腻', 1, (SELECT id FROM songs LIMIT 1 OFFSET 4), NOW() - INTERVAL 12 HOUR),
('这首歌治愈了我的心情', 1, (SELECT id FROM songs LIMIT 1 OFFSET 4), NOW() - INTERVAL 1 DAY);