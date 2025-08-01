-- 视听载体管理系统 - 删除所有表的脚本
-- 创建时间: 2024-01-01
-- 说明: 按照外键依赖关系的正确顺序删除所有表

SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- 删除表（按依赖关系顺序）
-- ----------------------------

-- 1. 删除操作日志表
DROP TABLE IF EXISTS `av_operation_log`;

-- 2. 删除设备状态历史表（如果存在）
DROP TABLE IF EXISTS `av_device_status_history`;

-- 3. 删除开关表
DROP TABLE IF EXISTS `av_switch`;

-- 4. 删除设备表
DROP TABLE IF EXISTS `av_device`;

-- 5. 删除站点表
DROP TABLE IF EXISTS `av_station`;

-- 6. 删除用户站点权限表（如果存在）
DROP TABLE IF EXISTS `sys_user_station`;

-- 7. 删除用户角色关联表
DROP TABLE IF EXISTS `sys_user_role`;

-- 8. 删除用户表
DROP TABLE IF EXISTS `sys_user`;

-- 9. 删除角色表
DROP TABLE IF EXISTS `sys_role`;

SET FOREIGN_KEY_CHECKS = 1;

-- ----------------------------
-- 验证删除结果
-- ----------------------------
SHOW TABLES;

SELECT '所有表已删除完成！' as message;
SELECT '现在可以执行 optimized_schema.sql 重新创建表结构' as next_step;