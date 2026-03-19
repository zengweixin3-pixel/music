package com.music.dto;

import com.music.entity.Song;

public class LikedSongDTO {
    private Long id;
    private Long userId;
    private Long songId;
    private Song song;
    private String createdAt;
    public LikedSongDTO() {}
    public LikedSongDTO(Long id, Long userId, Long songId, Song song, String createdAt) {
        this.id = id;
        this.userId = userId;
        this.songId = songId;
        this.song = song;
        this.createdAt = createdAt;
    }
    public Long getId() {
        return id;
    }
    public void setId(Long id) {
        this.id = id;
    }
    public Long getUserId() {
        return userId;
    }
    public void setUserId(Long userId) {
        this.userId = userId;
    }
    public Long getSongId() {
        return songId;
    }
    public void setSongId(Long songId) {
        this.songId = songId;
    }
    public Song getSong() {
        return song;
    }
    public void setSong(Song song) {
        this.song = song;
    }
    public String getCreatedAt() {
        return createdAt;
    }
    public void setCreatedAt(String createdAt) {
        this.createdAt = createdAt;
    }
}