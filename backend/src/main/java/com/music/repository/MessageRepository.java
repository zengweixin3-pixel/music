package com.music.repository;

import com.music.entity.Message;
import com.music.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface MessageRepository extends JpaRepository<Message, Long> {
  List<Message> findBySenderIdOrReceiverIdOrderByCreatedAtDesc(Long senderId, Long receiverId);

  List<Message> findBySenderAndReceiverOrderByCreatedAtAsc(User sender, User receiver);

  @Query("SELECT m FROM Message m WHERE m.sender.id = :senderId AND m.receiver.id = :receiverId ORDER BY m.createdAt ASC")
  List<Message> findBySenderAndReceiverIds(@Param("senderId") Long senderId, @Param("receiverId") Long receiverId);

  @Query("SELECT m FROM Message m WHERE (m.sender.id = :userId1 AND m.receiver.id = :userId2) OR (m.sender.id = :userId2 AND m.receiver.id = :userId1) ORDER BY m.createdAt ASC")
  List<Message> findConversation(@Param("userId1") Long userId1, @Param("userId2") Long userId2);

  @Query("SELECT m FROM Message m WHERE m.sender.id = :userId OR m.receiver.id = :userId ORDER BY m.createdAt DESC")
  List<Message> findAllUserMessages(@Param("userId") Long userId);

  @Query(value = "SELECT content FROM messages WHERE (sender_id = :userId1 AND receiver_id = :userId2) OR (sender_id = :userId2 AND receiver_id = :userId1) ORDER BY created_at DESC LIMIT 1", nativeQuery = true)
  String findLastMessageContent(@Param("userId1") Long userId1, @Param("userId2") Long userId2);

  @Query(value = "SELECT created_at FROM messages WHERE (sender_id = :userId1 AND receiver_id = :userId2) OR (sender_id = :userId2 AND receiver_id = :userId1) ORDER BY created_at DESC LIMIT 1", nativeQuery = true)
  String findLastMessageTime(@Param("userId1") Long userId1, @Param("userId2") Long userId2);

  @Query("SELECT COUNT(m) FROM Message m WHERE m.receiver.id = :userId AND m.isRead = false")
  Long countUnreadMessages(@Param("userId") Long userId);

  @Query("SELECT COUNT(m) FROM Message m WHERE m.sender.id = :partnerId AND m.receiver.id = :userId AND m.isRead = false")
  Long countUnreadFromPartner(@Param("userId") Long userId, @Param("partnerId") Long partnerId);

  @Query("SELECT m FROM Message m WHERE m.receiver.id = :userId AND m.isRead = false ORDER BY m.createdAt DESC")
  List<Message> findUnreadMessages(@Param("userId") Long userId);

  void deleteBySenderIdOrReceiverId(Long senderId, Long receiverId);
}
