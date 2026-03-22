package com.music.service;

import com.music.entity.ConversationPartner;
import com.music.entity.Message;
import com.music.entity.User;
import com.music.repository.MessageRepository;
import com.music.repository.FollowRepository;
import com.music.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;
import java.util.stream.Collectors;

@Service
public class MessageService {

  @Autowired
  private MessageRepository messageRepository;

  @Autowired
  private FollowRepository followRepository;

  @Autowired
  private UserRepository userRepository;

  public Message getMessageById(Long messageId) {
    return messageRepository.findById(messageId).orElse(null);
  }

  public List<Message> getAllMessages(Long userId) {
    return messageRepository.findBySenderIdOrReceiverIdOrderByCreatedAtDesc(userId, userId);
  }

  public List<ConversationPartner> getConversationPartners(Long userId) {
    List<Message> messages = messageRepository.findAllUserMessages(userId);
    Set<Long> partnerIds = new LinkedHashSet<>();
    for (Message m : messages) {
      if (m.getSender().getId().equals(userId)) {
        partnerIds.add(m.getReceiver().getId());
      } else {
        partnerIds.add(m.getSender().getId());
      }
    }
    List<ConversationPartner> result = new ArrayList<>();
    for (Long partnerId : partnerIds) {
      User partner = userRepository.findById(partnerId).orElse(null);
      if (partner == null) continue;
      ConversationPartner cp = new ConversationPartner();
      cp.setId(partner.getId());
      cp.setUsername(partner.getUsername());
      cp.setEmail(partner.getEmail());
      cp.setAvatar(partner.getAvatar());
      cp.setNickname(partner.getNickname());
      cp.setTotalListeningTime(partner.getTotalListeningTime());
      cp.setFollowersCount(partner.getFollowersCount());
      cp.setFollowingCount(partner.getFollowingCount());
      cp.setCreatedAt(partner.getCreatedAt());
      String lastMessage = messageRepository.findLastMessageContent(userId, partnerId);
      String lastMessageTime = messageRepository.findLastMessageTime(userId, partnerId);
      if (lastMessage != null) {
        cp.setLastMessage(lastMessage);
      }
      if (lastMessageTime != null) {
        try {
          cp.setLastMessageTime(java.time.LocalDateTime.parse(lastMessageTime));
        } catch (Exception e) {
          cp.setLastMessageTime(null);
        }
      }
      Long unreadCount = messageRepository.countUnreadFromPartner(userId, partnerId);
      cp.setUnreadCount(unreadCount != null ? unreadCount.intValue() : 0);
      result.add(cp);
    }
    return result;
  }

  public List<Message> getConversation(Long userId1, Long userId2) {
    return messageRepository.findConversation(userId1, userId2);
  }

  public Long getUnreadCount(Long userId) {
    return messageRepository.countUnreadMessages(userId);
  }

  public List<Message> getUnreadMessages(Long userId) {
    return messageRepository.findUnreadMessages(userId);
  }

  @Transactional
  public Message sendMessage(Long senderId, Long receiverId, String content) {
    Message message = new Message();
    message.setSender(new User());
    message.getSender().setId(senderId);
    message.setReceiver(new User());
    message.getReceiver().setId(receiverId);
    message.setContent(content);
    message.setIsRead(false);
    return messageRepository.save(message);
  }

  @Transactional
  public Message sendSongShareMessage(Long senderId, Long receiverId, Long songId, String songTitle, String songArtist, String songCover) {
    Message message = new Message();
    message.setSender(new User());
    message.getSender().setId(senderId);
    message.setReceiver(new User());
    message.getReceiver().setId(receiverId);
    message.setContent("分享了一首歌曲：" + songTitle);
    message.setMessageType("music");
    message.setSongId(songId);
    message.setSongName(songTitle);
    message.setSongArtist(songArtist);
    message.setSongCover(songCover);
    message.setIsRead(false);
    return messageRepository.save(message);
  }

  public List<User> getMutualFollowFriends(Long userId) {
    List<Long> mutualFollowIds = followRepository.findMutualFollowIds(userId);
    return userRepository.findAllById(mutualFollowIds);
  }

  @Transactional
  public void markAsRead(Long messageId) {
    Message message = messageRepository.findById(messageId).orElse(null);
    if (message != null) {
      message.setIsRead(true);
      messageRepository.save(message);
    }
  }

  @Transactional
  public void markConversationAsRead(Long userId1, Long userId2) {
    List<Message> messages = messageRepository.findConversation(userId1, userId2);
    messages.stream()
      .filter(m -> m.getReceiver().getId().equals(userId1))
      .forEach(m -> {
        m.setIsRead(true);
        messageRepository.save(m);
      });
  }

  @Transactional
  public void markAllAsRead(Long userId) {
    List<Message> unreadMessages = messageRepository.findUnreadMessages(userId);
    unreadMessages.forEach(m -> {
      m.setIsRead(true);
      messageRepository.save(m);
    });
  }

  public boolean canSendMessage(Long senderId, Long receiverId) {
    if (senderId.equals(receiverId)) {
      return false;
    }
    boolean isFollowing = followRepository.existsByFollowerIdAndFollowingId(senderId, receiverId);
    boolean isFollowedBy = followRepository.existsByFollowerIdAndFollowingId(receiverId, senderId);
    if (isFollowing && isFollowedBy) {
      return true;
    }
    List<Message> sentMessages = messageRepository.findBySenderAndReceiverIds(senderId, receiverId);
    return sentMessages.isEmpty();
  }

  @Transactional
  public void deleteConversation(Long userId1, Long userId2) {
    List<Message> messages = messageRepository.findConversation(userId1, userId2);
    messageRepository.deleteAll(messages);
  }

  @Transactional
  public void deleteMessage(Long messageId) {
    messageRepository.deleteById(messageId);
  }
}
