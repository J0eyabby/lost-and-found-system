-- Apply once to the existing lost_found database before deploying lifecycle pages.
ALTER TABLE items
    ADD COLUMN owner_hint TEXT NULL,
    ADD COLUMN resolved_at DATETIME NULL,
    ADD COLUMN resolution_type VARCHAR(30) NULL,
    ADD COLUMN reporter_return_consent TINYINT(1) NOT NULL DEFAULT 0;

ALTER TABLE claims
    ADD COLUMN owner_answer TEXT NULL,
    ADD COLUMN claimant_return_consent TINYINT(1) NOT NULL DEFAULT 0;

UPDATE items
INNER JOIN claims ON claims.item_id = items.item_id
SET items.resolved_at = COALESCE(claims.claim_date, NOW()),
    items.resolution_type = 'owner_claim'
WHERE claims.claim_status = 'approved'
  AND items.resolved_at IS NULL;
