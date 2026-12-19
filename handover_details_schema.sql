-- Apply once to add private handover instructions and a pinned meetup location.
-- Do not select these fields for public item listings.
ALTER TABLE items
    ADD COLUMN private_handover_contact TEXT NULL,
    ADD COLUMN private_handover_latitude DECIMAL(10, 7) NULL,
    ADD COLUMN private_handover_longitude DECIMAL(10, 7) NULL;
