-- Apply once to databases that have already run lifecycle_schema.sql.
-- Fresh databases receive this column from lifecycle_schema.sql.
ALTER TABLE claims
    ADD COLUMN claimant_return_consent TINYINT(1) NOT NULL DEFAULT 0;

UPDATE claims
INNER JOIN items ON items.item_id = claims.item_id
SET claims.claimant_return_consent = 1
WHERE claims.claim_status = 'approved'
  AND items.claimant_return_consent = 1;
