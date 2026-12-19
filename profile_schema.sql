ALTER TABLE users
    ADD COLUMN profile_photo VARCHAR(255) NULL;

CREATE TABLE email_change_requests (
    user_id INT NOT NULL PRIMARY KEY,
    pending_email VARCHAR(100) NOT NULL UNIQUE,
    token_hash CHAR(64) NOT NULL UNIQUE,
    expires_at DATETIME NOT NULL,
    INDEX idx_email_change_expires_at (expires_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
