CREATE TABLE movie_verdicts (
  id VARCHAR(36) NOT NULL PRIMARY KEY,
  user_id VARCHAR(36) NOT NULL,
  movie_id VARCHAR(36) NOT NULL,
  booking_id VARCHAR(36) NOT NULL,
  answers_json JSON NOT NULL,
  answer_names_json JSON NOT NULL,
  overall_rating INT NOT NULL,
  story_rating INT NOT NULL,
  acting_rating INT NOT NULL,
  music_rating INT NOT NULL,
  direction_rating INT NOT NULL,
  recommend_movie BOOLEAN NOT NULL,
  liked_most VARCHAR(1000),
  improvement_suggestion VARCHAR(1000),
  additional_comments VARCHAR(2000),
  submitted_at TIMESTAMP(6) NOT NULL,
  CONSTRAINT uk_movie_verdict_user_movie UNIQUE (user_id, movie_id),
  CONSTRAINT fk_movie_verdict_movie FOREIGN KEY (movie_id) REFERENCES movies(id),
  CONSTRAINT fk_movie_verdict_booking FOREIGN KEY (booking_id) REFERENCES bookings(id)
);
CREATE INDEX idx_movie_verdicts_movie_submitted ON movie_verdicts(movie_id, submitted_at);
CREATE INDEX idx_movie_verdicts_user_submitted ON movie_verdicts(user_id, submitted_at);
