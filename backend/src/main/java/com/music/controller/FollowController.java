package com.music.controller;

import com.music.entity.Follow;
import com.music.entity.User;
import com.music.service.FollowService;
import com.music.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/follows")
@CrossOrigin(origins = "*")
public class FollowController {
    @Autowired
    private FollowService followService;
    @Autowired
    private UserService userService;
    @PostMapping("/follow")
    public ResponseEntity<Map<String, Object>> followUser(@RequestBody Map<String, Long> request) {
        try {
            Long followerId = request.get("followerId");
            Long followingId = request.get("followingId");
            Follow follow = followService.followUser(followerId, followingId);
            Map<String, Object> response = new HashMap<>();
            response.put("success", true);
            response.put("message", "关注成功");
            response.put("data", follow);
            return ResponseEntity.ok(response);
        } catch (IllegalArgumentException e) {
            Map<String, Object> response = new HashMap<>();
            response.put("success", false);
            response.put("message", e.getMessage());
            return ResponseEntity.badRequest().body(response);
        }
    }
    @PostMapping("/unfollow")
    public ResponseEntity<Map<String, Object>> unfollowUser(@RequestBody Map<String, Long> request) {
        try {
            Long followerId = request.get("followerId");
            Long followingId = request.get("followingId");
            followService.unfollowUser(followerId, followingId);
            Map<String, Object> response = new HashMap<>();
            response.put("success", true);
            response.put("message", "取消关注成功");
            return ResponseEntity.ok(response);
        } catch (IllegalArgumentException e) {
            Map<String, Object> response = new HashMap<>();
            response.put("success", false);
            response.put("message", e.getMessage());
            return ResponseEntity.badRequest().body(response);
        }
    }
    @GetMapping("/check/{followerId}/{followingId}")
    public ResponseEntity<Map<String, Object>> checkFollowing(@PathVariable Long followerId, @PathVariable Long followingId) {
        boolean isFollowing = followService.isFollowing(followerId, followingId);
        Map<String, Object> response = new HashMap<>();
        response.put("success", true);
        response.put("isFollowing", isFollowing);
        return ResponseEntity.ok(response);
    }
    @GetMapping("/followers/{userId}")
    public ResponseEntity<Map<String, Object>> getFollowers(@PathVariable Long userId) {
        List<User> followers = followService.getFollowers(userId);
        Map<String, Object> response = new HashMap<>();
        response.put("success", true);
        response.put("data", followers);
        return ResponseEntity.ok(response);
    }
    @GetMapping("/following/{userId}")
    public ResponseEntity<Map<String, Object>> getFollowing(@PathVariable Long userId) {
        List<User> following = followService.getFollowing(userId);
        Map<String, Object> response = new HashMap<>();
        response.put("success", true);
        response.put("data", following);
        return ResponseEntity.ok(response);
    }
    @GetMapping("/counts/{userId}")
    public ResponseEntity<Map<String, Object>> getFollowCounts(@PathVariable Long userId) {
        Long followersCount = followService.getFollowersCount(userId);
        Long followingCount = followService.getFollowingCount(userId);
        Map<String, Object> response = new HashMap<>();
        response.put("success", true);
        response.put("followersCount", followersCount);
        response.put("followingCount", followingCount);
        return ResponseEntity.ok(response);
    }
}