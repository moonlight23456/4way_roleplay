-- 4WAY ROLEPLAY custom schema
-- MySQL 5.7+/MariaDB 10.4+ kompatibilis alap tablakat hasznal.

CREATE TABLE IF NOT EXISTS `4way_reports` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `player_identifier` VARCHAR(80) NOT NULL,
  `player_name` VARCHAR(64) NOT NULL,
  `category` VARCHAR(32) NOT NULL DEFAULT 'other',
  `subject` VARCHAR(100) NOT NULL,
  `message` TEXT NOT NULL,
  `status` ENUM('open','claimed','closed') NOT NULL DEFAULT 'open',
  `claimed_by` VARCHAR(80) NULL,
  `staff_reply` TEXT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `closed_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_4way_reports_status` (`status`),
  KEY `idx_4way_reports_player` (`player_identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `4way_admin_logs` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `staff_identifier` VARCHAR(80) NOT NULL,
  `staff_name` VARCHAR(64) NOT NULL,
  `action` VARCHAR(64) NOT NULL,
  `target_identifier` VARCHAR(80) NULL,
  `details` TEXT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_4way_admin_logs_staff` (`staff_identifier`),
  KEY `idx_4way_admin_logs_created` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `4way_activity_progress` (
  `identifier` VARCHAR(80) NOT NULL,
  `activity` VARCHAR(48) NOT NULL,
  `level` INT UNSIGNED NOT NULL DEFAULT 1,
  `xp` INT UNSIGNED NOT NULL DEFAULT 0,
  `completed` INT UNSIGNED NOT NULL DEFAULT 0,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`identifier`, `activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `4way_licenses` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `identifier` VARCHAR(80) NOT NULL,
  `license_type` VARCHAR(32) NOT NULL,
  `issued_by` VARCHAR(80) NOT NULL,
  `issued_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `expires_at` TIMESTAMP NULL,
  PRIMARY KEY (`id`),
  KEY `idx_4way_licenses_identifier` (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `4way_discoveries` (
  `identifier` VARCHAR(80) NOT NULL,
  `discovery_key` VARCHAR(64) NOT NULL,
  `discovered_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`identifier`, `discovery_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


CREATE TABLE IF NOT EXISTS `4way_anticheat_logs` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `identifier` VARCHAR(80) NULL,
  `player_name` VARCHAR(64) NOT NULL,
  `reason` VARCHAR(64) NOT NULL,
  `details` TEXT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_4way_ac_created` (`created_at`),
  KEY `idx_4way_ac_identifier` (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


CREATE TABLE IF NOT EXISTS `4way_player_logs` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `player_identifier` VARCHAR(80) NULL,
  `player_name` VARCHAR(64) NOT NULL,
  `event` VARCHAR(24) NOT NULL,
  `details` VARCHAR(1000) NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_4way_player_logs_identifier` (`player_identifier`),
  KEY `idx_4way_player_logs_created` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
