CREATE TABLE IF NOT EXISTS theatre_ratings (
    id VARCHAR(36) NOT NULL PRIMARY KEY,
    show_id VARCHAR(36) NOT NULL,
    movie_id VARCHAR(36) NOT NULL,
    theatre_id VARCHAR(36) NOT NULL,
    voter_id VARCHAR(64) NOT NULL,
    rating INT NOT NULL,
    created_at TIMESTAMP(6) NOT NULL,
    CONSTRAINT uk_theatre_rating_show_voter UNIQUE (show_id, voter_id),
    CONSTRAINT chk_theatre_rating_score CHECK (rating BETWEEN 1 AND 5),
    INDEX idx_theatre_rating_show (show_id),
    INDEX idx_theatre_rating_movie (movie_id)
);
