-- SPDX-License-Identifier: GPL-3.0-only
-- Copyright (C) 2022-2026 ESX Framework

SET @fourway_whitelisted_exists = (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'jobs' AND COLUMN_NAME = 'whitelisted');
SET @fourway_whitelisted_sql = IF(@fourway_whitelisted_exists = 0, 'ALTER TABLE `jobs` ADD `whitelisted` BOOLEAN NOT NULL DEFAULT FALSE', 'SELECT 1');
PREPARE fourway_whitelisted_stmt FROM @fourway_whitelisted_sql;
EXECUTE fourway_whitelisted_stmt;
DEALLOCATE PREPARE fourway_whitelisted_stmt;