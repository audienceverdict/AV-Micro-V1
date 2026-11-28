package com.slokam.av.repository;

import com.slokam.av.entity.TheatreRating;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import java.util.List;
import java.util.Optional;

public interface TheatreRatingRepository extends JpaRepository<TheatreRating, String> {
    Optional<TheatreRating> findByShowIdAndVoterId(String showId, String voterId);

    @Query("select r.rating from TheatreRating r where r.showId = :showId")
    List<Integer> findScoresByShowId(@Param("showId") String showId);

    List<TheatreRating> findByMovieIdOrderByCreatedAtDesc(String movieId);
}
