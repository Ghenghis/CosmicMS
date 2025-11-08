-- set-rates.sql
-- Some forks store rates in DB; others in configuration files.
-- If your fork stores in DB, adjust the table/column names below.
-- Placeholders: @EXP_RATE@, @DROP_RATE@, @MESO_RATE@

-- Option A (example): a `rates` table with columns (exp, drop, meso)
-- UPDATE rates SET exp=@EXP_RATE@, drop=@DROP_RATE@, meso=@MESO_RATE@;

-- Option B (example): a key/value `server_config` table
-- UPDATE server_config SET value=@EXP_RATE@ WHERE `key`='expRate';
-- UPDATE server_config SET value=@DROP_RATE@ WHERE `key`='dropRate';
-- UPDATE server_config SET value=@MESO_RATE@ WHERE `key`='mesoRate';
