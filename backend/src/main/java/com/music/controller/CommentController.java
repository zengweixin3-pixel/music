package com.music.controller;

import com.music.dto.ApiResponse;
import com.music.entity.Comment;
import com.music.service.CommentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/comments")
@CrossOrigin(origins = "*")
public class CommentController {
    @Autowired
    private CommentService commentService;
    @GetMapping("/song/{songId}")
    public ApiResponse<Page<Comment>> getCommentsBySongId(
            @PathVariable Long songId,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size) {
        return ApiResponse.success(commentService.getCommentsBySongId(songId, page, size));
    }
    @PostMapping
    public ApiResponse<Comment> createComment(@RequestBody Comment comment) {
        return ApiResponse.success(commentService.createComment(comment));
    }
}