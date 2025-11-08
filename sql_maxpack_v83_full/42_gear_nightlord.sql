USE cosmicms;

SET @CHAR_NAME := 'CHANGE_ME_NL';
SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME);
SET @AID := (SELECT accountid FROM characters WHERE id = @CID);

-- Example Balanced Fury / claw set; fill IDs from your GM Handbook.

-- This file is a template; edit before running.

SELECT @CID AS target_id, @AID AS account_id;
