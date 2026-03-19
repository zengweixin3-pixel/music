package com.music.controller;

import com.music.dto.ApiResponse;
import com.music.entity.Album;
import com.music.service.AlbumService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/albums")
@CrossOrigin(origins = "*")
public class AlbumController {
    @Autowired
    private AlbumService albumService;
    @GetMapping
    public ApiResponse<List<Album>> getAllAlbums() {
        return ApiResponse.success(albumService.getAllAlbums());
    }
    @GetMapping("/{id}")
    public ApiResponse<Album> getAlbumById(@PathVariable Long id) {
        return ApiResponse.success(albumService.getAlbumById(id));
    }
    @GetMapping("/artist/{artistId}")
    public ApiResponse<List<Album>> getAlbumsByArtist(@PathVariable Long artistId) {
        return ApiResponse.success(albumService.getAlbumsByArtist(artistId));
    }
    @PostMapping
    public ApiResponse<Album> createAlbum(@RequestBody Album album) {
        return ApiResponse.success(albumService.createAlbum(album));
    }
}