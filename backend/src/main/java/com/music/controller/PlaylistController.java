package com.music.controller;

import com.music.dto.ApiResponse;
import com.music.entity.Playlist;
import com.music.service.PlaylistService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/playlists")
@CrossOrigin(origins = "*")
public class PlaylistController {
    @Autowired
    private PlaylistService playlistService;
    @GetMapping
    public ApiResponse<List<Playlist>> getAllPlaylists() {
        return ApiResponse.success(playlistService.getAllPlaylists());
    }
    @GetMapping("/{id}")
    public ApiResponse<Playlist> getPlaylistById(@PathVariable Long id) {
        return ApiResponse.success(playlistService.getPlaylistById(id));
    }
    @GetMapping("/user/{userId}")
    public ApiResponse<List<Playlist>> getPlaylistsByUser(@PathVariable Long userId) {
        return ApiResponse.success(playlistService.getPlaylistsByUser(userId));
    }
    @PostMapping
    public ApiResponse<Playlist> createPlaylist(@RequestBody Playlist playlist) {
        return ApiResponse.success(playlistService.createPlaylist(playlist));
    }
    @PostMapping("/{playlistId}/songs/{songId}")
    public ApiResponse<Playlist> addSongToPlaylist(@PathVariable Long playlistId, @PathVariable Long songId) {
        return ApiResponse.success(playlistService.addSongToPlaylist(playlistId, songId));
    }
    @DeleteMapping("/{playlistId}/songs/{songId}")
    public ApiResponse<Playlist> removeSongFromPlaylist(@PathVariable Long playlistId, @PathVariable Long songId) {
        return ApiResponse.success(playlistService.removeSongFromPlaylist(playlistId, songId));
    }
}