-- SPDX-License-Identifier: GPL-3.0-only
-- Copyright (C) 2022-2026 ESX Framework

SET @fourway_guard_1_exists = (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND COLUMN_NAME = 'status');
SET @fourway_guard_1_sql = IF(@fourway_guard_1_exists = 0, 'ALTER TABLE `users` ADD COLUMN `status` LONGTEXT NULL', 'SELECT 1');
PREPARE fourway_stmt_1 FROM @fourway_guard_1_sql;
EXECUTE fourway_stmt_1;
DEALLOCATE PREPARE fourway_stmt_1;
