-- 50_drops_rich_but_safe.sql
-- Optional: make boss drops more generous without destroying balance.
-- Only run if you have a drop_data table in typical HeavenMS format.

USE cosmicms;

SET @HAS_DROP := (
  SELECT COUNT(*)
  FROM information_schema.tables
  WHERE table_schema = DATABASE()
    AND table_name = 'drop_data'
);

DO CASE WHEN @HAS_DROP = 0 THEN
  SIGNAL SQLSTATE '01000'
    SET MESSAGE_TEXT = 'drop_data table not found; skipping.';
END CASE;

-- Example: Zakum (8800002) dropping Onyx Apples & Chaos scrolls.
-- Adjust mob IDs and item IDs to your server.

INSERT INTO drop_data (dropperid, itemid, minimum_quantity, maximum_quantity, chance)
VALUES
(8800002, 2022179, 1, 3, 50000),  -- Onyx Apple ~5%
(8800002, 2049100, 1, 1, 10000);  -- Chaos Scroll ~1%
