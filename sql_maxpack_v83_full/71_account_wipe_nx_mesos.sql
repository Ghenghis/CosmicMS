USE cosmicms;

SET @ACC_NAME := 'fnice';

UPDATE accounts
SET nxCredit   = 0,
    maplePoint = 0,
    nxPrepaid  = 0
WHERE name = @ACC_NAME;
