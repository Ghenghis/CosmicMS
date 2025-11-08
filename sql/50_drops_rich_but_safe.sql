-- 50_drops_rich_but_safe.sql
-- Optional: only run if your schema has drop_data
USE cosmicms;

-- Zakum example (check your boss IDs)
INSERT INTO drop_data (dropperid, itemid, minimum_quantity, maximum_quantity, chance)
VALUES
(8800002, 2022179, 1, 3, 50000);  -- Onyx Apple ~5%

INSERT INTO drop_data (dropperid, itemid, minimum_quantity, maximum_quantity, chance)
VALUES
(8800002, 2049100, 1, 1, 10000);  -- Chaos Scroll ~1%

-- Horntail example
INSERT INTO drop_data (dropperid, itemid, minimum_quantity, maximum_quantity, chance)
VALUES
(8810018, 2022179, 1, 3, 50000);
