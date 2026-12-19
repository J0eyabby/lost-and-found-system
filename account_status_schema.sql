-- Apply once to an existing database before deploying account suspension features.
CREATE TABLE IF NOT EXISTS user_account_status (
    user_id INT NOT NULL PRIMARY KEY,
    is_active TINYINT(1) NOT NULL DEFAULT 1,
    suspension_reason VARCHAR(500) NULL,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_account_status_user
        FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

ALTER TABLE user_account_status
    ADD COLUMN IF NOT EXISTS suspension_reason VARCHAR(500) NULL;
