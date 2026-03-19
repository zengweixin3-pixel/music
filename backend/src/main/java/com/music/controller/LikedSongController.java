package com.music.controller;

import com.music.dto.LikedSongDTO;
import com.music.service.LikedSongService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/liked-songs")
@CrossOrigin(origins = "*")
public class LikedSongController {
    @Autowired
    private LikedSongService likedSongService;
    @GetMapping("/user/{userId}")
    public ResponseEntity<List<LikedSongDTO>> getUserLikedSongs(@PathVariable Long userId) {
        try {
            List<LikedSongDTO> likedSongs = likedSongService.getUserLikedSongs(userId);
            return ResponseEntity.ok(likedSongs);
        } catch (Exception e) {
            return ResponseEntity.badRequest().build();
        }
    }
    @PostMapping("/like")
    public ResponseEntity<LikedSongDTO> likeSong(@RequestParam Long userId, @RequestParam Long songId) {
        try {
            LikedSongDTO likedSong = likedSongService.likeSong(userId, songId);
            return ResponseEntity.ok(likedSong);
        } catch (Exception e) {
            return ResponseEntity.badRequest().build();
        }
    }
    @DeleteMapping("/unlike")
    public ResponseEntity<Void> unlikeSong(@RequestParam Long userId, @RequestParam Long songId) {
        try {
            likedSongService.unlikeSong(userId, songId);
            return ResponseEntity.ok().build();
        } catch (Exception e) {
            return ResponseEntity.badRequest().build();
        }
    }
    @GetMapping("/check")
    public ResponseEntity<Boolean> checkSongLiked(@RequestParam Long userId, @RequestParam Long songId) {
        try {
            boolean isLiked = likedSongService.isSongLiked(userId, songId);
            return ResponseEntity.ok(isLiked);
        } catch (Exception e) {
            return ResponseEntity.badRequest().build();
        }
    }
    @GetMapping("/ranking")
    public ResponseEntity<List<Map<String, Object>>> getRanking() {
        try {
            List<Map<String, Object>> ranking = likedSongService.getRanking();
            return ResponseEntity.ok(ranking);
        } catch (Exception e) {
            return ResponseEntity.badRequest().build();
        }
    }
}