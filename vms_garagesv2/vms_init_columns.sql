-- ========================================
-- vms_garagesv2 数据库字段初始化脚本
-- 请在数据库中运行此脚本一次
-- ========================================

-- 核心字段
ALTER TABLE `owned_vehicles` ADD COLUMN IF NOT EXISTS `garage` VARCHAR(255) DEFAULT NULL;
ALTER TABLE `owned_vehicles` ADD COLUMN IF NOT EXISTS `netid` INT(11) DEFAULT NULL;
ALTER TABLE `owned_vehicles` ADD COLUMN IF NOT EXISTS `position` LONGTEXT DEFAULT NULL;
ALTER TABLE `owned_vehicles` ADD COLUMN IF NOT EXISTS `parking_date` INT(11) DEFAULT NULL;
ALTER TABLE `owned_vehicles` ADD COLUMN IF NOT EXISTS `impound_date` INT(11) DEFAULT NULL;
ALTER TABLE `owned_vehicles` ADD COLUMN IF NOT EXISTS `impound_data` LONGTEXT DEFAULT NULL;
ALTER TABLE `owned_vehicles` ADD COLUMN IF NOT EXISTS `garageSpotID` INT(11) DEFAULT NULL;
ALTER TABLE `owned_vehicles` ADD COLUMN IF NOT EXISTS `tuning_data` LONGTEXT DEFAULT NULL;
ALTER TABLE `owned_vehicles` ADD COLUMN IF NOT EXISTS `type` VARCHAR(50) DEFAULT 'vehicle';
ALTER TABLE `owned_vehicles` ADD COLUMN IF NOT EXISTS `company` VARCHAR(255) DEFAULT NULL;
ALTER TABLE `owned_vehicles` ADD COLUMN IF NOT EXISTS `gang` VARCHAR(12) DEFAULT NULL;

-- xiaoha_realplate 真实车牌字段
ALTER TABLE `owned_vehicles` ADD COLUMN IF NOT EXISTS `realplate` VARCHAR(50) DEFAULT NULL;
ALTER TABLE `owned_vehicles` ADD COLUMN IF NOT EXISTS `realplate2` VARCHAR(50) DEFAULT NULL;
ALTER TABLE `owned_vehicles` ADD COLUMN IF NOT EXISTS `realplate3` VARCHAR(50) DEFAULT NULL;
ALTER TABLE `owned_vehicles` ADD COLUMN IF NOT EXISTS `agoplate` LONGTEXT DEFAULT NULL;
ALTER TABLE `owned_vehicles` ADD COLUMN IF NOT EXISTS `agoplate2` LONGTEXT DEFAULT NULL;
ALTER TABLE `owned_vehicles` ADD COLUMN IF NOT EXISTS `agoplate3` LONGTEXT DEFAULT NULL;
ALTER TABLE `owned_vehicles` ADD COLUMN IF NOT EXISTS `afterplate` LONGTEXT DEFAULT NULL;
ALTER TABLE `owned_vehicles` ADD COLUMN IF NOT EXISTS `afterplate2` LONGTEXT DEFAULT NULL;
ALTER TABLE `owned_vehicles` ADD COLUMN IF NOT EXISTS `afterplate3` LONGTEXT DEFAULT NULL;

-- 完成
SELECT 'vms_garagesv2 字段初始化完成！' AS Result;

