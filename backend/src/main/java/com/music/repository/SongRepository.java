package com.music.repository;

import com.music.entity.Song;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface SongRepository extends JpaRepository<Song, Long> {
    List<Song> findByArtistId(Long artistId);
    List<Song> findByAlbumId(Long albumId);
    @Query("SELECT s FROM Song s ORDER BY (s.likeCount + s.commentCount) DESC")
    List<Song> findTop10ByLikeCountAndCommentCount(Pageable pageable);
    @Query("SELECT s FROM Song s WHERE LOWER(s.title) LIKE LOWER(CONCAT('%', :keyword, '%')) OR LOWER(s.artist.name) LIKE LOWER(CONCAT('%', :keyword, '%'))")
    List<Song> searchByKeyword(@Param("keyword") String keyword);
}