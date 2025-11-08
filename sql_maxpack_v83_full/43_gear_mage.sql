USE cosmicms;

SET @CHAR_NAME := 'CHANGE_ME_MAGE';
SET @CID := (SELECT id FROM characters WHERE name = @CHAR_NAME);
SET @AID := (SELECT accountid FROM characters WHERE id = @CID);

-- Template for mage gear; adjust item IDs & stats as desired.

SELECT @CID AS target_id, @AID AS account_id;
