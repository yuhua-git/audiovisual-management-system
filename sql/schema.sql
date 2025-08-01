-- 视听载体管理系统数据库建表脚本
-- 创建时间: 2024-01-01
-- 数据库: audiovisual_db

-- 设置字符集
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- 1. 站点信息表
-- ----------------------------
DROP TABLE IF EXISTS `av_station`;
CREATE TABLE `av_station` (
  `station_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '站点ID',
  `station_name` varchar(100) NOT NULL COMMENT '站点名称',
  `station_code` varchar(50) NOT NULL COMMENT '站点编码',
  `line_name` varchar(100) DEFAULT NULL COMMENT '线路名称',
  `description` text DEFAULT NULL COMMENT '站点描述',
  `create_time` timestamp DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`station_id`),
  UNIQUE KEY `uk_station_code` (`station_code`),
  KEY `idx_station_code` (`station_code`),
  KEY `idx_line_name` (`line_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='站点信息表';

-- ----------------------------
-- 2. 设备信息表
-- ----------------------------
DROP TABLE IF EXISTS `av_device`;
CREATE TABLE `av_device` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '设备ID',
  `device_code` varchar(50) NOT NULL COMMENT '设备编码',
  `device_name` varchar(100) NOT NULL COMMENT '设备名称',
  `station_id` bigint(20) NOT NULL COMMENT '站点ID',
  `station_name` varchar(100) DEFAULT NULL COMMENT '站点名称',
  `ip` varchar(15) NOT NULL COMMENT '设备IP地址',
  `port` int(11) NOT NULL COMMENT '端口号',
  `device_type` tinyint(4) DEFAULT 1 COMMENT '设备类型：1-摄像头，2-音响，3-显示器',
  `model` varchar(100) DEFAULT NULL COMMENT '设备型号',
  `status` tinyint(4) DEFAULT 0 COMMENT '设备状态：0-离线，1-在线',
  `baud_rate` int(11) DEFAULT 9600 COMMENT '串口参数-波特率',
  `data_bits` tinyint(4) DEFAULT 8 COMMENT '串口参数-数据位',
  `parity` tinyint(4) DEFAULT 0 COMMENT '串口参数-校验位：0-无，1-奇校验，2-偶校验',
  `stop_bits` tinyint(4) DEFAULT 1 COMMENT '串口参数-停止位',
  `description` varchar(500) DEFAULT NULL COMMENT '设备描述',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_device_code` (`device_code`),
  KEY `idx_station_id` (`station_id`),
  KEY `idx_device_type` (`device_type`),
  KEY `idx_status` (`status`),
  CONSTRAINT `fk_device_station` FOREIGN KEY (`station_id`) REFERENCES `av_station` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='设备信息表';

-- ----------------------------
-- 3. 开关信息表
-- ----------------------------
DROP TABLE IF EXISTS `av_switch`;
CREATE TABLE `av_switch` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '开关ID',
  `switch_name` varchar(100) NOT NULL COMMENT '开关名称',
  `device_id` bigint(20) NOT NULL COMMENT '设备ID',
  `device_name` varchar(100) DEFAULT NULL COMMENT '设备名称',
  `switch_code` varchar(50) NOT NULL COMMENT '开关编码',
  `control_cmd_on` varchar(100) NOT NULL COMMENT '开启指令',
  `control_cmd_off` varchar(100) NOT NULL COMMENT '关闭指令',
  `status` tinyint(4) DEFAULT 0 COMMENT '开关状态：0-关闭，1-开启',
  `description` varchar(500) DEFAULT NULL COMMENT '开关描述',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_switch_code` (`switch_code`),
  KEY `idx_device_id` (`device_id`),
  KEY `idx_status` (`status`),
  CONSTRAINT `fk_switch_device` FOREIGN KEY (`device_id`) REFERENCES `av_device` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='开关信息表';

-- ----------------------------
-- 4. 操作日志表
-- ----------------------------
DROP TABLE IF EXISTS `av_operation_log`;
CREATE TABLE `av_operation_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '日志ID',
  `user_id` bigint(20) DEFAULT NULL COMMENT '操作用户ID',
  `username` varchar(50) DEFAULT NULL COMMENT '操作用户名',
  `device_id` bigint(20) DEFAULT NULL COMMENT '设备ID',
  `device_name` varchar(100) DEFAULT NULL COMMENT '设备名称',
  `switch_id` bigint(20) DEFAULT NULL COMMENT '开关ID',
  `switch_name` varchar(100) DEFAULT NULL COMMENT '开关名称',
  `operation_type` tinyint(4) NOT NULL COMMENT '操作类型：1-开启，2-关闭，3-查询状态',
  `operation_content` varchar(500) NOT NULL COMMENT '操作内容',
  `result` tinyint(4) NOT NULL COMMENT '操作结果：0-失败，1-成功',
  `fail_reason` varchar(500) DEFAULT NULL COMMENT '失败原因',
  `operate_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '操作时间',
  `operate_ip` varchar(15) DEFAULT NULL COMMENT '操作IP',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_device_id` (`device_id`),
  KEY `idx_switch_id` (`switch_id`),
  KEY `idx_operate_time` (`operate_time`),
  KEY `idx_operation_type` (`operation_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='操作日志表';

-- ----------------------------
-- 5. 用户表（用于权限管理）
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(50) NOT NULL COMMENT '用户名',
  `password` varchar(100) NOT NULL COMMENT '密码',
  `real_name` varchar(50) DEFAULT NULL COMMENT '真实姓名',
  `email` varchar(100) DEFAULT NULL COMMENT '邮箱',
  `phone` varchar(20) DEFAULT NULL COMMENT '手机号',
  `status` tinyint(4) DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- ----------------------------
-- 6. 角色表
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(50) NOT NULL COMMENT '角色名称',
  `role_code` varchar(50) NOT NULL COMMENT '角色编码',
  `description` varchar(200) DEFAULT NULL COMMENT '角色描述',
  `status` tinyint(4) DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_role_code` (`role_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='角色表';

-- ----------------------------
-- 7. 用户角色关联表
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_role` (`user_id`,`role_id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_role_id` (`role_id`),
  CONSTRAINT `fk_user_role_user` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_user_role_role` FOREIGN KEY (`role_id`) REFERENCES `sys_role` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户角色关联表';

SET FOREIGN_KEY_CHECKS = 1;