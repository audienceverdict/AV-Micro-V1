package com.slokam.av.entity;

import jakarta.persistence.*;
import java.time.Instant;
import java.util.UUID;

@Entity
@Table(name = "theatre_ratings", uniqueConstraints =
        @UniqueConstraint(name = "uk_theatre_rating_show_voter", columnNames = {"show_id", "voter_id"}))
public class TheatreRating {
    @Id
    @Column(length = 36)
    public String id = UUID.randomUUID().toString();

    @Column(name = "show_id", nullable = false, length = 36)
    public String showId;

    @Column(name = "movie_id", nullable = false, length = 36)
    public String movieId;

    @Column(name = "theatre_id", nullable = false, length = 36)
    public String theatreId;

    @Column(name = "voter_id", nullable = false, length = 64)
    public String voterId;

    @Column(nullable = false)
    public int rating;

    @Column(nullable = false)
    public Instant createdAt = Instant.now();
}
