package com.music.controller;

import com.music.dto.ApiResponse;
import com.music.entity.Song;
import com.music.service.SongService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/songs")
@CrossOrigin(origins = "*")
public class SongController {
    @Autowired
    private SongService songService;
    @GetMapping
    public ApiResponse<List<Song>> getAllSongs() {
        return ApiResponse.success(songService.getAllSongs());
    }
    @GetMapping("/{id}")
    public ApiResponse<Song> getSongById(@PathVariable Long id) {
        return ApiResponse.success(songService.getSongById(id));
    }
    @GetMapping("/artist/{artistId}")
    public ApiResponse<List<Song>> getSongsByArtist(@PathVariable Long artistId) {
        return ApiResponse.success(songService.getSongsByArtist(artistId));
    }
    @GetMapping("/album/{albumId}")
    public ApiResponse<List<Song>> getSongsByAlbum(@PathVariable Long albumId) {
        return ApiResponse.success(songService.getSongsByAlbum(albumId));
    }
    @GetMapping("/top")
    public ApiResponse<List<Song>> getTopSongs() {
        return ApiResponse.success(songService.getTopSongs());
    }
    @GetMapping("/search")
    public ApiResponse<List<Song>> searchSongs(@RequestParam String keyword) {
        return ApiResponse.success(songService.searchSongs(keyword));
    }
    @PostMapping("/{id}/play")
    public ApiResponse<Void> incrementPlayCount(@PathVariable Long id) {
        songService.incrementPlayCount(id);
        return ApiResponse.success(null);
    }
    @PostMapping
    public ApiResponse<Song> createSong(@RequestBody Song song) {
        return ApiResponse.success(songService.createSong(song));
    }
}