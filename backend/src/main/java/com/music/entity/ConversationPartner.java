package com.music.entity;

import lombok.Data;
import java.time.LocalDateTime;

@Data
public class ConversationPartner {
    private Long id;
    private String username;
    private String email;
    private String avatar;
    private String nickname;
    private Long totalListeningTime;
    private Integer followersCount;
    private Integer followingCount;
    private LocalDateTime createdAt;
    private String lastMessage;
    private LocalDateTime lastMessageTime;
    private Integer unreadCount;
}