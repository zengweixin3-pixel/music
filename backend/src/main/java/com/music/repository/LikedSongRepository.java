package com.music.repository;

import com.music.entity.LikedSong;
import com.music.entity.User;
import com.music.entity.Song;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;
import java.util.List;
import java.util.Optional;

@Repository
public interface LikedSongRepository extends JpaRepository<LikedSong, Long> {
    List<LikedSong> findByUserId(Long userId);
    Optional<LikedSong> findByUserIdAndSongId(Long userId, Long songId);
    void deleteByUserIdAndSongId(Long userId, Long songId);
    @Modifying
    @Query("DELETE FROM LikedSong l WHERE l.user.id = :userId")
    void deleteByUserId(Long userId);
    boolean existsByUserIdAndSongId(Long userId, Long songId);
}