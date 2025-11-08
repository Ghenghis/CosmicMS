USE cosmicms;

-- Adjust column names to match your accounts schema if different.

SET @ACC_NAME := 'fnice';

UPDATE accounts
SET nxCredit   = 999999999,
    maplePoint = 999999999,
    nxPrepaid  = 999999999
WHERE name = @ACC_NAME;
