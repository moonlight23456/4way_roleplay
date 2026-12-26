-- SPDX-License-Identifier: GPL-3.0-only
-- Copyright (C) 2022-2026 ESX Framework

SET @esx_death_migration := (SELECT IF(
	EXISTS(SELECT 1 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND COLUMN_NAME = 'is_dead'),
	'SELECT 1',
	'SET @fourway_guard_1_exists = (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND COLUMN_NAME = 'is_dead');
SET @fourway_guard_1_sql = IF(@fourway_guard_1_exists = 0, 'ALTER TABLE `users` ADD COLUMN `is_dead` TINYINT(1) NOT NULL DEFAULT 0''))', 'SELECT 1');
PREPARE fourway_stmt_1 FROM @fourway_guard_1_sql;
EXECUTE fourway_stmt_1;
DEALLOCATE PREPARE fourway_stmt_1;
PREPARE s FROM @esx_death_migration; EXECUTE s; DEALLOCATE PREPARE s;

SET @esx_death_migration := (SELECT IF(
	EXISTS(SELECT 1 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND COLUMN_NAME = 'death_time'),
	'SELECT 1',
	'SET @fourway_guard_2_exists = (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND COLUMN_NAME = 'death_time');
SET @fourway_guard_2_sql = IF(@fourway_guard_2_exists = 0, 'ALTER TABLE `users` ADD COLUMN `death_time` BIGINT NULL DEFAULT NULL''))', 'SELECT 1');
PREPARE fourway_stmt_2 FROM @fourway_guard_2_sql;
EXECUTE fourway_stmt_2;
DEALLOCATE PREPARE fourway_stmt_2;
PREPARE s FROM @esx_death_migration; EXECUTE s; DEALLOCATE PREPARE s;
