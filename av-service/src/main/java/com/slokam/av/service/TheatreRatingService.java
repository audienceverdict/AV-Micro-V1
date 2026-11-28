package com.slokam.av.service;

import com.slokam.av.entity.TheatreRating;
import com.slokam.av.exception.custom.ApiException;
import com.slokam.av.repository.MovieRepository;
import com.slokam.av.repository.ShowRepository;
import com.slokam.av.repository.TheatreRatingRepository;
import com.slokam.av.repository.TheatreRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.LinkedHashMap;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.UUID;

@Service
public class TheatreRatingService {
    private final TheatreRatingRepository ratings;
    private final ShowRepository shows;
    private final TheatreRepository theatres;
    private final MovieRepository movies;

    public TheatreRatingService(TheatreRatingRepository ratings, ShowRepository shows,
            TheatreRepository theatres, MovieRepository movies) {
        this.ratings = ratings;
        this.shows = shows;
        this.theatres = theatres;
        this.movies = movies;
    }

    @Transactional
    public TheatreRating vote(String theatreId, String showId, int score, String voterId) {
        if (score < 1 || score > 5)
            throw new ApiException(400, "INVALID_RATING", "Rating must be between 1 and 5");
        if (voterId == null || voterId.isBlank() || voterId.length() > 64)
            throw new ApiException(400, "VOTER_ID_REQUIRED", "A client-generated voterId is required");
        var show = shows.findById(showId)
                .orElseThrow(() -> new ApiException(404, "SHOW_NOT_FOUND", "Show not found"));
        if (!show.theatreId.equals(theatreId))
            throw new ApiException(400, "SHOW_THEATRE_MISMATCH", "Show does not belong to this theatre");
        theatres.findById(theatreId)
                .orElseThrow(() -> new ApiException(404, "THEATRE_NOT_FOUND", "Theatre not found"));
        movies.findById(show.movieId)
                .orElseThrow(() -> new ApiException(404, "MOVIE_NOT_FOUND", "Movie not found"));
        if (ratings.findByShowIdAndVoterId(showId, voterId).isPresent())
            throw new ApiException(409, "RATING_ALREADY_SUBMITTED", "You have already rated this show");
        var rating = new TheatreRating();
        rating.id = UUID.randomUUID().toString();
        rating.showId = showId;
        rating.movieId = show.movieId;
        rating.theatreId = theatreId;
        rating.voterId = voterId;
        rating.rating = score;
        return ratings.save(rating);
    }

    public RatingSummary summary(String theatreId, String showId) {
        var show = shows.findById(showId)
                .orElseThrow(() -> new ApiException(404, "SHOW_NOT_FOUND", "Show not found"));
        if (!show.theatreId.equals(theatreId))
            throw new ApiException(400, "SHOW_THEATRE_MISMATCH", "Show does not belong to this theatre");
        var distribution = new LinkedHashMap<Integer, Long>();
        for (int star = 1; star <= 5; star++) distribution.put(star, 0L);
        long total = 0;
        for (int score : ratings.findScoresByShowId(showId)) {
            total += score;
            distribution.compute(score, (key, count) -> count + 1);
        }
        long count = distribution.values().stream().mapToLong(Long::longValue).sum();
        return new RatingSummary(show.movieId, theatreId, showId,
                count == 0 ? 0 : (double) total / count, count, distribution);
    }

    public MovieRatingSummary movieSummary(String movieId) {
        movies.findById(movieId)
                .orElseThrow(() -> new ApiException(404, "MOVIE_NOT_FOUND", "Movie not found"));
        var byShow = new LinkedHashMap<String, List<Integer>>();
        ratings.findByMovieIdOrderByCreatedAtDesc(movieId)
                .forEach(rating -> byShow.computeIfAbsent(rating.showId, ignored -> new ArrayList<>()).add(rating.rating));
        var showSummaries = new ArrayList<RatingSummary>();
        long totalCount = 0;
        long totalScore = 0;
        var totalDistribution = emptyDistribution();
        for (var entry : byShow.entrySet()) {
            var show = shows.findById(entry.getKey()).orElse(null);
            if (show == null) continue;
            var distribution = emptyDistribution();
            long scoreTotal = 0;
            for (int score : entry.getValue()) {
                if (score < 1 || score > 5) continue;
                scoreTotal += score;
                distribution.compute(score, (key, count) -> count + 1);
                totalDistribution.compute(score, (key, count) -> count + 1);
            }
            long count = distribution.values().stream().mapToLong(Long::longValue).sum();
            totalCount += count;
            totalScore += scoreTotal;
            showSummaries.add(new RatingSummary(movieId, show.theatreId, show.id,
                    count == 0 ? 0 : (double) scoreTotal / count, count, distribution));
        }
        return new MovieRatingSummary(movieId, totalCount == 0 ? 0 : (double) totalScore / totalCount,
                totalCount, totalDistribution, showSummaries);
    }

    private LinkedHashMap<Integer, Long> emptyDistribution() {
        var distribution = new LinkedHashMap<Integer, Long>();
        for (int star = 1; star <= 5; star++) distribution.put(star, 0L);
        return distribution;
    }

    public record RatingSummary(String movieId, String theatreId, String showId,
            double average, long count, Map<Integer, Long> distribution) {}
    public record MovieRatingSummary(String movieId, double average, long count,
            Map<Integer, Long> distribution, List<RatingSummary> shows) {}
}
