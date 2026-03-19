-- 更新歌手头像
UPDATE artists SET avatar = 'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?w=300&h=300&fit=crop' WHERE name = '周杰伦';
UPDATE artists SET avatar = 'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=300&h=300&fit=crop' WHERE name = '林俊杰';
UPDATE artists SET avatar = 'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=300&h=300&fit=crop' WHERE name = '陈奕迅';

-- 更新专辑封面
UPDATE albums SET cover = 'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?w=300&h=300&fit=crop' WHERE title = '七里香';
UPDATE albums SET cover = 'https://images.unsplash.com/photo-1459749411175-04bf5292ceea?w=300&h=300&fit=crop' WHERE title = '江南';
UPDATE albums SET cover = 'https://images.unsplash.com/photo-1514320291840-2e0a9bf2a9ae?w=300&h=300&fit=crop' WHERE title = '十年';

-- 查看更新结果
SELECT name, avatar FROM artists;
SELECT title, cover FROM albums;