-- Repeatable ESX skin column migration for illenium-appearance.
SET @fourway_skin_exists = (
  SELECT COUNT(*) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME = 'users'
    AND COLUMN_NAME = 'skin'
);
SET @fourway_skin_sql = IF(
  @fourway_skin_exists = 0,
  'ALTER TABLE `users` ADD COLUMN `skin` LONGTEXT NULL DEFAULT NULL',
  'SELECT 1'
);
PREPARE fourway_skin_stmt FROM @fourway_skin_sql;
EXECUTE fourway_skin_stmt;
DEALLOCATE PREPARE fourway_skin_stmt;
