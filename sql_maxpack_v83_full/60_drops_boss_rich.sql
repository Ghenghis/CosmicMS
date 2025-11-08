USE cosmicms;

-- Example for Zakum; adjust IDs & ensure drop_data exists.

INSERT INTO drop_data (dropperid, itemid, minimum_quantity, maximum_quantity, chance)
VALUES
  (8800002, 2022179, 1, 3, 50000),   -- Onyx Apple ~5%
  (8800002, 2049100, 1, 1, 8000);    -- Chaos Scroll ~0.8%
