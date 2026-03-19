package com.music.service;

import com.music.entity.Playlist;
import com.music.entity.Song;
import com.music.repository.PlaylistRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

@Service
public class PlaylistService {
    @Autowired
    private PlaylistRepository playlistRepository;
    public List<Playlist> getAllPlaylists() {
        return playlistRepository.findAll();
    }
    public Playlist getPlaylistById(Long id) {
        return playlistRepository.findById(id).orElse(null);
    }
    public List<Playlist> getPlaylistsByUser(Long userId) {
        return playlistRepository.findByUserId(userId);
    }
    @Transactional
    public Playlist createPlaylist(Playlist playlist) {
        return playlistRepository.save(playlist);
    }
    @Transactional
    public Playlist addSongToPlaylist(Long playlistId, Long songId) {
        Playlist playlist = playlistRepository.findById(playlistId)
                .orElseThrow(() -> new RuntimeException("播放列表不存在"));
        Song song = new Song();
        song.setId(songId);
        playlist.getSongs().add(song);
        return playlistRepository.save(playlist);
    }
    @Transactional
    public Playlist removeSongFromPlaylist(Long playlistId, Long songId) {
        Playlist playlist = playlistRepository.findById(playlistId)
                .orElseThrow(() -> new RuntimeException("播放列表不存在"));
        playlist.getSongs().removeIf(song -> song.getId().equals(songId));
        return playlistRepository.save(playlist);
    }
}