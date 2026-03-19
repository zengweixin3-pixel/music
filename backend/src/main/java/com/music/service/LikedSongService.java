package com.music.service;

import com.music.dto.LikedSongDTO;
import com.music.entity.LikedSong;
import com.music.entity.Song;
import com.music.entity.User;
import com.music.repository.LikedSongRepository;
import com.music.repository.SongRepository;
import com.music.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
public class LikedSongService {
    @Autowired
    private LikedSongRepository likedSongRepository;
    @Autowired
    private UserRepository userRepository;
    @Autowired
    private SongRepository songRepository;
    private final DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm");
    public List<LikedSongDTO> getUserLikedSongs(Long userId) {
        List<LikedSong> likedSongs = likedSongRepository.findByUserId(userId);
        return likedSongs.stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
    }
    @Transactional
    public LikedSongDTO likeSong(Long userId, Long songId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("用户不存在"));
        Song song = songRepository.findById(songId)
                .orElseThrow(() -> new RuntimeException("歌曲不存在"));
        if (likedSongRepository.existsByUserIdAndSongId(userId, songId)) {
            throw new RuntimeException("已经点赞过该歌曲");
        }
        LikedSong likedSong = new LikedSong(user, song);
        likedSong = likedSongRepository.save(likedSong);
        song.setLikeCount(song.getLikeCount() + 1);
        songRepository.save(song);
        return convertToDTO(likedSong);
    }
    @Transactional
    public void unlikeSong(Long userId, Long songId) {
        if (!likedSongRepository.existsByUserIdAndSongId(userId, songId)) {
            throw new RuntimeException("未点赞过该歌曲");
        }
        likedSongRepository.deleteByUserIdAndSongId(userId, songId);
        Song song = songRepository.findById(songId).orElse(null);
        if (song != null && song.getLikeCount() > 0) {
            song.setLikeCount(song.getLikeCount() - 1);
            songRepository.save(song);
        }
    }
    public boolean isSongLiked(Long userId, Long songId) {
        return likedSongRepository.existsByUserIdAndSongId(userId, songId);
    }
    public List<Map<String, Object>> getRanking() {
        List<LikedSong> allLikedSongs = likedSongRepository.findAll();
        Map<Long, Long> userLikedCount = allLikedSongs.stream()
                .collect(Collectors.groupingBy(
                        likedSong -> likedSong.getUser().getId(),
                        Collectors.counting()
                ));
        return userLikedCount.entrySet().stream()
                .sorted((e1, e2) -> Long.compare(e2.getValue(), e1.getValue()))
                .map(entry -> {
                    User user = userRepository.findById(entry.getKey())
                            .orElse(null);
                    Map<String, Object> userRanking = new java.util.HashMap<>();
                    userRanking.put("id", user != null ? user.getId() : null);
                    userRanking.put("username", user != null ? user.getUsername() : "");
                    userRanking.put("nickname", user != null ? user.getNickname() : "");
                    userRanking.put("avatar", user != null ? user.getAvatar() : "");
                    userRanking.put("likedCount", entry.getValue());
                    return userRanking;
                })
                .collect(Collectors.toList());
    }
    private LikedSongDTO convertToDTO(LikedSong likedSong) {
        return new LikedSongDTO(
                likedSong.getId(),
                likedSong.getUser().getId(),
                likedSong.getSong().getId(),
                likedSong.getSong(),
                likedSong.getCreatedAt().format(formatter)
        );
    }
}