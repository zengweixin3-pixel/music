package com.music.service;

import com.music.dto.ApiResponse;
import com.music.entity.Comment;
import com.music.entity.Song;
import com.music.repository.CommentRepository;
import com.music.repository.SongRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class CommentService {
    @Autowired
    private CommentRepository commentRepository;
    @Autowired
    private SongRepository songRepository;
    public Page<Comment> getCommentsBySongId(Long songId, int page, int size) {
        PageRequest pageRequest = PageRequest.of(page, size);
        return commentRepository.findBySongIdOrderByCreatedAtDesc(songId, pageRequest);
    }
    @Transactional
    public Comment createComment(Comment comment) {
        Comment savedComment = commentRepository.save(comment);
        Song song = songRepository.findById(comment.getSong().getId()).orElse(null);
        if (song != null) {
            song.setCommentCount(song.getCommentCount() + 1);
            songRepository.save(song);
        }
        return savedComment;
    }
}