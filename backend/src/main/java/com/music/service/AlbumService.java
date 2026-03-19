package com.music.service;

import com.music.entity.Album;
import com.music.repository.AlbumRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class AlbumService {
    @Autowired
    private AlbumRepository albumRepository;
    public List<Album> getAllAlbums() {
        return albumRepository.findAll();
    }
    public Album getAlbumById(Long id) {
        return albumRepository.findById(id).orElse(null);
    }
    public List<Album> getAlbumsByArtist(Long artistId) {
        return albumRepository.findAll().stream()
                .filter(album -> album.getArtist() != null && album.getArtist().getId().equals(artistId))
                .toList();
    }
    public Album createAlbum(Album album) {
        return albumRepository.save(album);
    }
}