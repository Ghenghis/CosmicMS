USE cosmicms;

SET @GOOD_NAME := 'Admin';
SET @BAD_NAME  := 'NeoGODspeed';

SET @GID := (SELECT id FROM characters WHERE name = @GOOD_NAME);
SET @BID := (SELECT id FROM characters WHERE name = @BAD_NAME);

SELECT 'GOOD CORE' AS section;
SELECT * FROM characters WHERE id = @GID;

SELECT 'BAD CORE' AS section;
SELECT * FROM characters WHERE id = @BID;
