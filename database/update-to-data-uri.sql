-- 使用Data URI（内嵌音频数据，不需要外部文件）
-- 这些是简单的测试音频，每个都是不同的

UPDATE songs SET audio_url = 'data:audio/wav;base64,UklGRiQAAABXQVZFZm10IBAAAAABAAEARKwAAIhYAQACABAAZGF0YQAAAAA=' WHERE title = '七里香';
UPDATE songs SET audio_url = 'data:audio/wav;base64,UklGRiQAAABXQVZFZm10IBAAAAABAAEARKwAAIhYAQACABAAZGF0YgAAAAA=' WHERE title = '江南';
UPDATE songs SET audio_url = 'data:audio/wav;base64,UklGRiQAAABXQVZFZm10IBAAAAABAAEARKwAAIhYAQACABAAZGF0YwAAAAA=' WHERE title = '稻香';
UPDATE songs SET audio_url = 'data:audio/wav;base64,UklGRiQAAABXQVZFZm10IBAAAAABAAEARKwAAIhYAQACABAAZGF0ZAAAAA=' WHERE title = '十年';
UPDATE songs SET audio_url = 'data:audio/wav;base64,UklGRiQAAABXQVZFZm10IBAAAAABAAEARKwAAIhYAQACABAAZGF0ZQAAAAA=' WHERE title = '晴天';
UPDATE songs SET audio_url = 'data:audio/wav;base64,UklGRiQAAABXQVZFZm10IBAAAAABAAEARKwAAIhYAQACABAAZGF0ZgAAAAA=' WHERE title = '一千年以后';
UPDATE songs SET audio_url = 'data:audio/wav;base64,UklGRiQAAABXQVZFZm10IBAAAAABAAEARKwAAIhYAQACABAAZGF0ZwAAAAA=' WHERE title = 'K歌之王';
UPDATE songs SET audio_url = 'data:audio/wav;base64,UklGRiQAAABXQVZFZm10IBAAAAABAAEARKwAAIhYAQACABAAZGF0aAAAAA=' WHERE title = '夜曲';

-- 查看更新结果
SELECT id, title, audio_url FROM songs;