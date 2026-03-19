package com.music.controller;

import com.music.dto.ApiResponse;
import com.music.entity.Artist;
import com.music.service.ArtistService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/artists")
@CrossOrigin(origins = "*")
public class ArtistController {
    @Autowired
    private ArtistService artistService;
    @GetMapping
    public ApiResponse<List<Artist>> getAllArtists() {
        return ApiResponse.success(artistService.getAllArtists());
    }
    @GetMapping("/{id}")
    public ApiResponse<Artist> getArtistById(@PathVariable Long id) {
        return ApiResponse.success(artistService.getArtistById(id));
    }
    @PostMapping
    public ApiResponse<Artist> createArtist(@RequestBody Artist artist) {
        return ApiResponse.success(artistService.createArtist(artist));
    }
}