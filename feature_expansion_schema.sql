-- Apply once after advanced_settings_schema.sql, lifecycle_schema.sql,
-- and claimant_consent_schema.sql.
ALTER TABLE items
    ADD COLUMN last_confirmed_at DATETIME NULL,
    ADD COLUMN reporter_return_confirmed_at DATETIME NULL,
    ADD COLUMN is_hidden TINYINT(1) NOT NULL DEFAULT 0,
    ADD COLUMN moderation_reason VARCHAR(500) NULL;

ALTER TABLE claims
    ADD COLUMN decision_reason VARCHAR(1000) NULL,
    ADD COLUMN reviewed_at DATETIME NULL,
    ADD COLUMN claimant_return_confirmed_at DATETIME NULL;

ALTER TABLE user_account_status
    ADD COLUMN IF NOT EXISTS suspension_reason VARCHAR(500) NULL;

CREATE TABLE IF NOT EXISTS claim_messages (
    message_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    claim_id INT NOT NULL,
    sender_user_id INT NOT NULL,
    message_body TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_claim_messages (claim_id, created_at),
    CONSTRAINT fk_claim_messages_claim
        FOREIGN KEY (claim_id) REFERENCES claims(claim_id) ON DELETE CASCADE,
    CONSTRAINT fk_claim_messages_sender
        FOREIGN KEY (sender_user_id) REFERENCES users(user_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS claim_match_feedback (
    feedback_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    source_item_id INT NOT NULL,
    matched_item_id INT NOT NULL,
    feedback VARCHAR(20) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uq_match_feedback (user_id, source_item_id, matched_item_id),
    CONSTRAINT fk_match_feedback_user
        FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    CONSTRAINT fk_match_feedback_source
        FOREIGN KEY (source_item_id) REFERENCES items(item_id) ON DELETE CASCADE,
    CONSTRAINT fk_match_feedback_matched
        FOREIGN KEY (matched_item_id) REFERENCES items(item_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS claim_experience_feedback (
    feedback_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    claim_id INT NOT NULL,
    user_id INT NOT NULL,
    rating TINYINT UNSIGNED NOT NULL,
    message VARCHAR(1000) NOT NULL DEFAULT '',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uq_claim_experience_feedback (claim_id, user_id),
    CONSTRAINT fk_claim_experience_claim
        FOREIGN KEY (claim_id) REFERENCES claims(claim_id) ON DELETE CASCADE,
    CONSTRAINT fk_claim_experience_user
        FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
