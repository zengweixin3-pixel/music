package com.music.service;

import com.music.entity.Song;
import com.music.repository.SongRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

@Service
public class SongService {
    @Autowired
    private SongRepository songRepository;
    public List<Song> getAllSongs() {
        return songRepository.findAll();
    }
    public Song getSongById(Long id) {
        return songRepository.findById(id).orElse(null);
    }
    public List<Song> getSongsByArtist(Long artistId) {
        return songRepository.findByArtistId(artistId);
    }
    public List<Song> getSongsByAlbum(Long albumId) {
        return songRepository.findByAlbumId(albumId);
    }
    public List<Song> getTopSongs() {
        return songRepository.findTop10ByLikeCountAndCommentCount(org.springframework.data.domain.PageRequest.of(0, 10));
    }
    @Transactional
    public Song createSong(Song song) {
        return songRepository.save(song);
    }
    @Transactional
    public void incrementPlayCount(Long id) {
        Song song = songRepository.findById(id).orElseThrow(() -> new RuntimeException("歌曲不存在"));
        song.setPlayCount(song.getPlayCount() + 1);
        songRepository.save(song);
    }
    public List<Song> searchSongs(String keyword) {
        return songRepository.searchByKeyword(keyword);
    }
}