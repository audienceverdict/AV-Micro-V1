CREATE TABLE show_booking_invitees (
    id VARCHAR(36) NOT NULL PRIMARY KEY,
    show_id VARCHAR(36) NOT NULL,
    user_id VARCHAR(36) NOT NULL,
    created_at TIMESTAMP NOT NULL,
    CONSTRAINT fk_show_booking_invitees_show FOREIGN KEY (show_id) REFERENCES shows(id) ON DELETE CASCADE,
    CONSTRAINT uk_show_booking_invitees_show_user UNIQUE (show_id, user_id)
);
CREATE INDEX ix_show_booking_invitees_user ON show_booking_invitees(user_id, show_id);
