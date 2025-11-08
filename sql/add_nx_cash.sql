-- Add NX Cash to account
USE cosmicms;

SET @ACCOUNT_NAME := 'fnice';
SET @ACC_ID := (SELECT id FROM accounts WHERE name = @ACCOUNT_NAME LIMIT 1);

-- Update account with NX credits
UPDATE accounts
SET 
  nxCredit = 999999999,
  maplePoint = 999999999,
  nxPrepaid = 999999999
WHERE id = @ACC_ID;

SELECT 'NX Cash added!' AS status;
SELECT name, nxCredit, maplePoint, nxPrepaid FROM accounts WHERE id = @ACC_ID;
