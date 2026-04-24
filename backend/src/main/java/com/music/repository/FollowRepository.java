package com.music.repository;

import com.music.entity.Follow;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import java.util.List;
import java.util.Optional;

@Repository
public interface FollowRepository extends JpaRepository<Follow, Long> {
    Optional<Follow> findByFollowerIdAndFollowingId(Long followerId, Long followingId);
    @Query(value = "SELECT * FROM follows WHERE follower_id = :followerId", nativeQuery = true)
    List<Follow> findByFollowerId(@Param("followerId") Long followerId);
    @Query(value = "SELECT * FROM follows WHERE following_id = :followingId", nativeQuery = true)
    List<Follow> findByFollowingId(@Param("followingId") Long followingId);
    @Query("SELECT COUNT(f) FROM Follow f WHERE f.following.id = :userId")
    Long countFollowers(@Param("userId") Long userId);
    @Query("SELECT COUNT(f) FROM Follow f WHERE f.follower.id = :userId")
    Long countFollowing(@Param("userId") Long userId);
    boolean existsByFollowerIdAndFollowingId(Long followerId, Long followingId);
    @Query(value = "SELECT f1.following_id FROM follows f1 INNER JOIN follows f2 ON f1.following_id = f2.follower_id WHERE f1.follower_id = :userId", nativeQuery = true)
    List<Long> findMutualFollowIds(@Param("userId") Long userId);
    @Query(value = "SELECT following_id FROM follows WHERE follower_id = :userId", nativeQuery = true)
    List<Long> findFollowingIdsByFollowerId(@Param("userId") Long userId);
}