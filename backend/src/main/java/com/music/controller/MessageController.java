package com.music.controller;

import com.music.entity.ConversationPartner;
import com.music.entity.Message;
import com.music.entity.User;
import com.music.service.MessageService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/messages")
@CrossOrigin(origins = "*")
public class MessageController {

  @Autowired
  private MessageService messageService;

  @GetMapping("/conversations")
  public ResponseEntity<?> getConversations(@RequestParam Long userId) {
    try {
      List<ConversationPartner> partners = messageService.getConversationPartners(userId);
      return ResponseEntity.ok(partners);
    } catch (Exception e) {
      return ResponseEntity.status(500).body(Map.of("error", e.getMessage()));
    }
  }

  @GetMapping("/conversation/{userId1}/{userId2}")
  public ResponseEntity<?> getConversation(
    @PathVariable Long userId1,
    @PathVariable Long userId2) {
    try {
      List<Message> messages = messageService.getConversation(userId1, userId2);
      return ResponseEntity.ok(messages);
    } catch (Exception e) {
      return ResponseEntity.status(500).body(Map.of("error", e.getMessage()));
    }
  }

  @PostMapping("/send")
  public ResponseEntity<?> sendMessage(@RequestBody Map<String, Object> request) {
    try {
      Long senderId = Long.valueOf(request.get("senderId").toString());
      Long receiverId = Long.valueOf(request.get("receiverId").toString());
      String content = request.get("content").toString();

      if (content == null || content.trim().isEmpty()) {
        return ResponseEntity.badRequest().body(Map.of("error", "消息内容不能为空"));
      }

      if (!messageService.canSendMessage(senderId, receiverId)) {
        return ResponseEntity.badRequest().body(Map.of("error", "无法发送消息，请先互相关注"));
      }

      Message message = messageService.sendMessage(senderId, receiverId, content);
      return ResponseEntity.ok(message);
    } catch (Exception e) {
      return ResponseEntity.status(500).body(Map.of("error", e.getMessage()));
    }
  }

  @PutMapping("/read/{messageId}")
  public ResponseEntity<?> markAsRead(@PathVariable Long messageId) {
    try {
      messageService.markAsRead(messageId);
      return ResponseEntity.ok(Map.of("success", true));
    } catch (Exception e) {
      return ResponseEntity.status(500).body(Map.of("error", e.getMessage()));
    }
  }

  @PutMapping("/conversation/read/{userId1}/{userId2}")
  public ResponseEntity<?> markConversationAsRead(
    @PathVariable Long userId1,
    @PathVariable Long userId2) {
    try {
      messageService.markConversationAsRead(userId1, userId2);
      return ResponseEntity.ok(Map.of("success", true));
    } catch (Exception e) {
      return ResponseEntity.status(500).body(Map.of("error", e.getMessage()));
    }
  }

  @PutMapping("/read-all")
  public ResponseEntity<?> markAllAsRead(@RequestParam Long userId) {
    try {
      messageService.markAllAsRead(userId);
      return ResponseEntity.ok(Map.of("success", true));
    } catch (Exception e) {
      return ResponseEntity.status(500).body(Map.of("error", e.getMessage()));
    }
  }

  @GetMapping("/unread-count")
  public ResponseEntity<?> getUnreadCount(@RequestParam Long userId) {
    try {
      Long count = messageService.getUnreadCount(userId);
      return ResponseEntity.ok(Map.of("count", count));
    } catch (Exception e) {
      return ResponseEntity.status(500).body(Map.of("error", e.getMessage()));
    }
  }

  @GetMapping("/unread")
  public ResponseEntity<?> getUnreadMessages(@RequestParam Long userId) {
    try {
      List<Message> messages = messageService.getUnreadMessages(userId);
      return ResponseEntity.ok(messages);
    } catch (Exception e) {
      return ResponseEntity.status(500).body(Map.of("error", e.getMessage()));
    }
  }

  @DeleteMapping("/{messageId}")
  public ResponseEntity<?> deleteMessage(@PathVariable Long messageId) {
    try {
      messageService.deleteMessage(messageId);
      return ResponseEntity.ok(Map.of("success", true));
    } catch (Exception e) {
      return ResponseEntity.status(500).body(Map.of("error", e.getMessage()));
    }
  }

  @DeleteMapping("/conversation/{userId1}/{userId2}")
  public ResponseEntity<?> deleteConversation(
    @PathVariable Long userId1,
    @PathVariable Long userId2) {
    try {
      messageService.deleteConversation(userId1, userId2);
      return ResponseEntity.ok(Map.of("success", true));
    } catch (Exception e) {
      return ResponseEntity.status(500).body(Map.of("error", e.getMessage()));
    }
  }

  @GetMapping("/can-send")
  public ResponseEntity<?> canSendMessage(@RequestParam Long senderId, @RequestParam Long receiverId) {
    try {
      boolean canSend = messageService.canSendMessage(senderId, receiverId);
      return ResponseEntity.ok(Map.of("canSend", canSend));
    } catch (Exception e) {
      return ResponseEntity.status(500).body(Map.of("error", e.getMessage()));
    }
  }

  @GetMapping("/mutual-friends")
  public ResponseEntity<?> getMutualFollowFriends(@RequestParam Long userId) {
    try {
      List<User> friends = messageService.getMutualFollowFriends(userId);
      return ResponseEntity.ok(friends);
    } catch (Exception e) {
      return ResponseEntity.status(500).body(Map.of("error", e.getMessage()));
    }
  }

  @PostMapping("/share-song")
  public ResponseEntity<?> shareSong(@RequestBody Map<String, Object> request) {
    try {
      Long senderId = Long.valueOf(request.get("senderId").toString());
      Long receiverId = Long.valueOf(request.get("receiverId").toString());
      Long songId = Long.valueOf(request.get("songId").toString());
      String songTitle = request.get("songTitle").toString();
      String songArtist = request.get("songArtist") != null ? request.get("songArtist").toString() : "未知歌手";
      String songCover = request.get("songCover") != null ? request.get("songCover").toString() : "";
      Message message = messageService.sendSongShareMessage(senderId, receiverId, songId, songTitle, songArtist, songCover);
      return ResponseEntity.ok(message);
    } catch (Exception e) {
      return ResponseEntity.status(500).body(Map.of("error", e.getMessage()));
    }
  }
}
