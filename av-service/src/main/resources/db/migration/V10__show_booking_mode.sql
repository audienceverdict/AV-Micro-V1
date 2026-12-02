ALTER TABLE shows ADD COLUMN booking_mode VARCHAR(20) NOT NULL DEFAULT 'OPEN';
UPDATE shows SET booking_mode = 'SCHEDULED' WHERE booking_opens IS NOT NULL AND booking_opens > CURRENT_TIMESTAMP;
