-- SPDX-License-Identifier: GPL-3.0-only
-- Copyright (C) 2022-2026 ESX Framework

CREATE TABLE IF NOT EXISTS `addon_account` (
	`name` VARCHAR(60) NOT NULL,
	`label` VARCHAR(100) NOT NULL,
	`shared` INT NOT NULL,

	PRIMARY KEY (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `addon_account_data` (
	`id` INT NOT NULL AUTO_INCREMENT,
	`account_name` VARCHAR(100) DEFAULT NULL,
	`money` INT NOT NULL,
	`owner` VARCHAR(60) DEFAULT NULL,
	`owner_key` VARCHAR(60) GENERATED ALWAYS AS (COALESCE(`owner`, '')) STORED,

	PRIMARY KEY (`id`),
	UNIQUE KEY `uq_addon_account_owner_key` (`account_name`, `owner_key`),
	UNIQUE INDEX `index_addon_account_data_account_name_owner` (`account_name`, `owner`),
	INDEX `index_addon_account_data_account_name` (`account_name`),
	INDEX `index_addon_account_data_owner_account_name` (`owner`, `account_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Compatibility for existing databases created before these indexes existed.
SET @addon_account_index := (SELECT IF(
	EXISTS(SELECT 1 FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'addon_account_data' AND INDEX_NAME = 'index_addon_account_data_account_name_owner'),
	'SELECT 1',
	'SET @fourway_guard_1_exists = (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'addon_account_data' AND INDEX_NAME = 'index_addon_account_data_account_name_owner');
SET @fourway_guard_1_sql = IF(@fourway_guard_1_exists = 0, 'ALTER TABLE `addon_account_data` ADD UNIQUE INDEX `index_addon_account_data_account_name_owner` (`account_name`, `owner`)''))', 'SELECT 1');
PREPARE fourway_stmt_1 FROM @fourway_guard_1_sql;
EXECUTE fourway_stmt_1;
DEALLOCATE PREPARE fourway_stmt_1;
PREPARE s FROM @addon_account_index; EXECUTE s; DEALLOCATE PREPARE s;

SET @addon_account_index := (SELECT IF(
	EXISTS(SELECT 1 FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'addon_account_data' AND INDEX_NAME = 'index_addon_account_data_account_name'),
	'SELECT 1',
	'SET @fourway_guard_2_exists = (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'addon_account_data' AND INDEX_NAME = 'index_addon_account_data_account_name');
SET @fourway_guard_2_sql = IF(@fourway_guard_2_exists = 0, 'ALTER TABLE `addon_account_data` ADD INDEX `index_addon_account_data_account_name` (`account_name`)''))', 'SELECT 1');
PREPARE fourway_stmt_2 FROM @fourway_guard_2_sql;
EXECUTE fourway_stmt_2;
DEALLOCATE PREPARE fourway_stmt_2;
PREPARE s FROM @addon_account_index; EXECUTE s; DEALLOCATE PREPARE s;

SET @addon_account_index := (SELECT IF(
	EXISTS(SELECT 1 FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'addon_account_data' AND INDEX_NAME = 'index_addon_account_data_owner_account_name'),
	'SELECT 1',
	'SET @fourway_guard_3_exists = (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'addon_account_data' AND INDEX_NAME = 'index_addon_account_data_owner_account_name');
SET @fourway_guard_3_sql = IF(@fourway_guard_3_exists = 0, 'ALTER TABLE `addon_account_data` ADD INDEX `index_addon_account_data_owner_account_name` (`owner`, `account_name`)''))', 'SELECT 1');
PREPARE fourway_stmt_3 FROM @fourway_guard_3_sql;
EXECUTE fourway_stmt_3;
DEALLOCATE PREPARE fourway_stmt_3;
PREPARE s FROM @addon_account_index; EXECUTE s; DEALLOCATE PREPARE s;
