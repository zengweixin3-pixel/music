package com.music.service;

import com.music.entity.Follow;
import com.music.entity.User;
import com.music.repository.FollowRepository;
import com.music.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.ArrayList;
import java.util.List;

@Service
public class FollowService {
    @Autowired
    private FollowRepository followRepository;
    @Autowired
    private UserRepository userRepository;
    @Autowired
    private MessageService messageService;
    @Transactional
    public Follow followUser(Long followerId, Long followingId) {
        if (followerId.equals(followingId)) {
            throw new IllegalArgumentException("不能关注自己");
        }
        if (followRepository.existsByFollowerIdAndFollowingId(followerId, followingId)) {
            throw new IllegalArgumentException("已经关注该用户");
        }
        User follower = userRepository.findById(followerId)
                .orElseThrow(() -> new IllegalArgumentException("关注者不存在"));
        User following = userRepository.findById(followingId)
                .orElseThrow(() -> new IllegalArgumentException("被关注者不存在"));
        Follow follow = new Follow();
        follow.setFollower(follower);
        follow.setFollowing(following);
        followRepository.save(follow);
        following.setFollowersCount(following.getFollowersCount() + 1);
        follower.setFollowingCount(follower.getFollowingCount() + 1);
        userRepository.save(following);
        userRepository.save(follower);
        messageService.sendMessage(followerId, followingId, follower.getUsername() + " 关注了你");
        return follow;
    }
    @Transactional
    public void unfollowUser(Long followerId, Long followingId) {
        Follow follow = followRepository.findByFollowerIdAndFollowingId(followerId, followingId)
                .orElseThrow(() -> new IllegalArgumentException("未关注该用户"));
        User follower = userRepository.findById(followerId)
                .orElseThrow(() -> new IllegalArgumentException("关注者不存在"));
        User following = userRepository.findById(followingId)
                .orElseThrow(() -> new IllegalArgumentException("被关注者不存在"));
        followRepository.delete(follow);
        following.setFollowersCount(Math.max(0, following.getFollowersCount() - 1));
        follower.setFollowingCount(Math.max(0, follower.getFollowingCount() - 1));
        userRepository.save(following);
        userRepository.save(follower);
    }
    public boolean isFollowing(Long followerId, Long followingId) {
        return followRepository.existsByFollowerIdAndFollowingId(followerId, followingId);
    }
    @Transactional(readOnly = true)
    public List<User> getFollowers(Long userId) {
        List<Follow> follows = followRepository.findByFollowingId(userId);
        System.out.println("获取用户 " + userId + " 的粉丝列表，找到 " + follows.size() + " 条关注记录");
        List<User> followers = new ArrayList<>();
        for (Follow follow : follows) {
            User follower = follow.getFollower();
            System.out.println("粉丝ID: " + follower.getId() + ", 用户名: " + follower.getUsername());
            followers.add(follower);
        }
        System.out.println("最终返回粉丝列表: " + followers.size() + " 人");
        return followers;
    }
    @Transactional(readOnly = true)
    public List<User> getFollowing(Long userId) {
        List<Follow> follows = followRepository.findByFollowerId(userId);
        System.out.println("获取用户 " + userId + " 的关注列表，找到 " + follows.size() + " 条关注记录");
        List<User> following = new ArrayList<>();
        for (Follow follow : follows) {
            User followingUser = follow.getFollowing();
            System.out.println("关注ID: " + followingUser.getId() + ", 用户名: " + followingUser.getUsername());
            following.add(followingUser);
        }
        System.out.println("最终返回关注列表: " + following.size() + " 人");
        return following;
    }
    public Long getFollowersCount(Long userId) {
        return followRepository.countFollowers(userId);
    }
    public Long getFollowingCount(Long userId) {
        return followRepository.countFollowing(userId);
    }
}