-- 视听载体管理系统优化版数据库建表脚本
-- 创建时间: 2024-01-01
-- 说明: 基于站点关联关系优化的表结构设计
-- 优化要点: 用户表增加站点关联，完善权限控制体系

SET NAMES utf8mb4;
SET sql_mode = 'STRICT_TRANS_TABLES,NO_ZERO_DATE,NO_ZERO_IN_DATE,ERROR_FOR_DIVISION_BY_ZERO';
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- 1. 站点信息表 (核心基础表)
-- ----------------------------
DROP TABLE IF EXISTS `av_station`;
CREATE TABLE `av_station` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '站点ID',
  `station_name` varchar(100) NOT NULL COMMENT '站点名称',
  `station_code` varchar(50) NOT NULL COMMENT '站点编码',
  `line_id` bigint(20) DEFAULT NULL COMMENT '线路ID',
  `line_name` varchar(100) DEFAULT NULL COMMENT '线路名称',
  `location` varchar(200) DEFAULT NULL COMMENT '地理位置',
  `latitude` decimal(10,7) DEFAULT NULL COMMENT '纬度',
  `longitude` decimal(10,7) DEFAULT NULL COMMENT '经度',
  `contact_person` varchar(50) DEFAULT NULL COMMENT '联系人',
  `contact_phone` varchar(20) DEFAULT NULL COMMENT '联系电话',
  `status` tinyint(4) DEFAULT 1 COMMENT '站点状态：0-停用，1-启用',
  `description` varchar(500) DEFAULT NULL COMMENT '站点描述',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_station_code` (`station_code`),
  KEY `idx_line_id` (`line_id`),
  KEY `idx_status` (`status`),
  KEY `idx_station_name` (`station_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='站点信息表';

-- ----------------------------
-- 2. 用户表 (增加站点关联)
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(50) NOT NULL COMMENT '用户名',
  `password` varchar(100) NOT NULL COMMENT '密码',
  `real_name` varchar(50) DEFAULT NULL COMMENT '真实姓名',
  `email` varchar(100) DEFAULT NULL COMMENT '邮箱',
  `phone` varchar(20) DEFAULT NULL COMMENT '手机号',
  `station_id` bigint(20) DEFAULT NULL COMMENT '所属站点ID',
  `station_name` varchar(100) DEFAULT NULL COMMENT '所属站点名称',
  `department` varchar(100) DEFAULT NULL COMMENT '部门',
  `position` varchar(50) DEFAULT NULL COMMENT '职位',
  `status` tinyint(4) DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
  `last_login_time` datetime DEFAULT NULL COMMENT '最后登录时间',
  `last_login_ip` varchar(15) DEFAULT NULL COMMENT '最后登录IP',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_username` (`username`),
  KEY `idx_station_id` (`station_id`),
  KEY `idx_status` (`status`),
  KEY `idx_real_name` (`real_name`),
  CONSTRAINT `fk_user_station` FOREIGN KEY (`station_id`) REFERENCES `av_station` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- ----------------------------
-- 3. 角色表
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(50) NOT NULL COMMENT '角色名称',
  `role_code` varchar(50) NOT NULL COMMENT '角色编码',
  `description` varchar(200) DEFAULT NULL COMMENT '角色描述',
  `data_scope` tinyint(4) DEFAULT 1 COMMENT '数据权限：1-全部，2-本站点，3-本人',
  `status` tinyint(4) DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_role_code` (`role_code`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='角色表';

-- ----------------------------
-- 4. 用户角色关联表
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_role` (`user_id`,`role_id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_role_id` (`role_id`),
  CONSTRAINT `fk_user_role_user` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_user_role_role` FOREIGN KEY (`role_id`) REFERENCES `sys_role` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户角色关联表';

-- ----------------------------
-- 5. 用户站点权限表 (新增)
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_station`;
CREATE TABLE `sys_user_station` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `station_id` bigint(20) NOT NULL COMMENT '站点ID',
  `permission_level` tinyint(4) DEFAULT 1 COMMENT '权限级别：1-查看，2-操作，3-管理',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_station` (`user_id`,`station_id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_station_id` (`station_id`),
  KEY `idx_permission_level` (`permission_level`),
  CONSTRAINT `fk_user_station_user` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_user_station_station` FOREIGN KEY (`station_id`) REFERENCES `av_station` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户站点权限表';

-- ----------------------------
-- 6. 设备信息表 (优化版)
-- ----------------------------
DROP TABLE IF EXISTS `av_device`;
CREATE TABLE `av_device` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '设备ID',
  `device_code` varchar(50) NOT NULL COMMENT '设备编码',
  `device_name` varchar(100) NOT NULL COMMENT '设备名称',
  `station_id` bigint(20) NOT NULL COMMENT '站点ID',
  `station_name` varchar(100) DEFAULT NULL COMMENT '站点名称(冗余字段)',
  `ip` varchar(15) NOT NULL COMMENT '设备IP地址',
  `port` int(11) NOT NULL COMMENT '端口号',
  `device_type` tinyint(4) DEFAULT 1 COMMENT '设备类型：1-摄像头，2-音响，3-显示器，4-投影仪，5-LED屏',
  `model` varchar(100) DEFAULT NULL COMMENT '设备型号',
  `manufacturer` varchar(100) DEFAULT NULL COMMENT '制造商',
  `serial_number` varchar(100) DEFAULT NULL COMMENT '序列号',
  `purchase_date` date DEFAULT NULL COMMENT '采购日期',
  `warranty_date` date DEFAULT NULL COMMENT '保修到期日期',
  `status` tinyint(4) DEFAULT 0 COMMENT '设备状态：0-离线，1-在线，2-故障，3-维护中',
  `baud_rate` int(11) DEFAULT 9600 COMMENT '串口参数-波特率',
  `data_bits` tinyint(4) DEFAULT 8 COMMENT '串口参数-数据位',
  `parity` tinyint(4) DEFAULT 0 COMMENT '串口参数-校验位：0-无，1-奇校验，2-偶校验',
  `stop_bits` tinyint(4) DEFAULT 1 COMMENT '串口参数-停止位',
  `location_detail` varchar(200) DEFAULT NULL COMMENT '设备具体位置',
  `responsible_person` varchar(50) DEFAULT NULL COMMENT '负责人',
  `description` varchar(500) DEFAULT NULL COMMENT '设备描述',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `last_check_time` datetime DEFAULT NULL COMMENT '最后检查时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_device_code` (`device_code`),
  KEY `idx_station_id` (`station_id`),
  KEY `idx_device_type` (`device_type`),
  KEY `idx_status` (`status`),
  KEY `idx_ip_port` (`ip`,`port`),
  KEY `idx_manufacturer` (`manufacturer`),
  CONSTRAINT `fk_device_station` FOREIGN KEY (`station_id`) REFERENCES `av_station` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='设备信息表';

-- ----------------------------
-- 7. 开关信息表 (优化版)
-- ----------------------------
DROP TABLE IF EXISTS `av_switch`;
CREATE TABLE `av_switch` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '开关ID',
  `switch_name` varchar(100) NOT NULL COMMENT '开关名称',
  `device_id` bigint(20) NOT NULL COMMENT '设备ID',
  `device_name` varchar(100) DEFAULT NULL COMMENT '设备名称(冗余字段)',
  `station_id` bigint(20) NOT NULL COMMENT '站点ID(冗余字段，便于查询)',
  `switch_code` varchar(50) NOT NULL COMMENT '开关编码',
  `switch_type` tinyint(4) DEFAULT 1 COMMENT '开关类型：1-电源，2-功能，3-模式切换',
  `control_cmd_on` varchar(100) NOT NULL COMMENT '开启指令',
  `control_cmd_off` varchar(100) NOT NULL COMMENT '关闭指令',
  `status` tinyint(4) DEFAULT 0 COMMENT '开关状态：0-关闭，1-开启，2-未知',
  `is_enabled` tinyint(4) DEFAULT 1 COMMENT '是否启用：0-禁用，1-启用',
  `sort_order` int(11) DEFAULT 0 COMMENT '排序序号',
  `description` varchar(500) DEFAULT NULL COMMENT '开关描述',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `last_control_time` datetime DEFAULT NULL COMMENT '最后控制时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_switch_code` (`switch_code`),
  KEY `idx_device_id` (`device_id`),
  KEY `idx_station_id` (`station_id`),
  KEY `idx_status` (`status`),
  KEY `idx_switch_type` (`switch_type`),
  KEY `idx_sort_order` (`sort_order`),
  CONSTRAINT `fk_switch_device` FOREIGN KEY (`device_id`) REFERENCES `av_device` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_switch_station` FOREIGN KEY (`station_id`) REFERENCES `av_station` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='开关信息表';

-- ----------------------------
-- 8. 操作日志表 (优化版)
-- ----------------------------
DROP TABLE IF EXISTS `av_operation_log`;
CREATE TABLE `av_operation_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '日志ID',
  `user_id` bigint(20) DEFAULT NULL COMMENT '操作用户ID',
  `username` varchar(50) DEFAULT NULL COMMENT '操作用户名',
  `station_id` bigint(20) DEFAULT NULL COMMENT '站点ID',
  `station_name` varchar(100) DEFAULT NULL COMMENT '站点名称',
  `device_id` bigint(20) DEFAULT NULL COMMENT '设备ID',
  `device_name` varchar(100) DEFAULT NULL COMMENT '设备名称',
  `switch_id` bigint(20) DEFAULT NULL COMMENT '开关ID',
  `switch_name` varchar(100) DEFAULT NULL COMMENT '开关名称',
  `operation_type` tinyint(4) NOT NULL COMMENT '操作类型：1-开启，2-关闭，3-查询状态，4-配置修改，5-批量操作',
  `operation_content` varchar(500) NOT NULL COMMENT '操作内容',
  `operation_params` text DEFAULT NULL COMMENT '操作参数(JSON格式)',
  `result` tinyint(4) NOT NULL COMMENT '操作结果：0-失败，1-成功，2-部分成功',
  `fail_reason` varchar(500) DEFAULT NULL COMMENT '失败原因',
  `response_time` int(11) DEFAULT NULL COMMENT '响应时间(毫秒)',
  `operate_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '操作时间',
  `operate_ip` varchar(15) DEFAULT NULL COMMENT '操作IP',
  `user_agent` varchar(500) DEFAULT NULL COMMENT '用户代理',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_station_id` (`station_id`),
  KEY `idx_device_id` (`device_id`),
  KEY `idx_switch_id` (`switch_id`),
  KEY `idx_operate_time` (`operate_time`),
  KEY `idx_operation_type` (`operation_type`),
  KEY `idx_result` (`result`),
  CONSTRAINT `fk_log_user` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_log_station` FOREIGN KEY (`station_id`) REFERENCES `av_station` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_log_device` FOREIGN KEY (`device_id`) REFERENCES `av_device` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_log_switch` FOREIGN KEY (`switch_id`) REFERENCES `av_switch` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='操作日志表';

-- ----------------------------
-- 9. 设备状态历史表 (新增)
-- ----------------------------
DROP TABLE IF EXISTS `av_device_status_history`;
CREATE TABLE `av_device_status_history` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `device_id` bigint(20) NOT NULL COMMENT '设备ID',
  `station_id` bigint(20) NOT NULL COMMENT '站点ID',
  `old_status` tinyint(4) DEFAULT NULL COMMENT '原状态',
  `new_status` tinyint(4) NOT NULL COMMENT '新状态',
  `change_reason` varchar(200) DEFAULT NULL COMMENT '状态变更原因',
  `check_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '检查时间',
  PRIMARY KEY (`id`),
  KEY `idx_device_id` (`device_id`),
  KEY `idx_station_id` (`station_id`),
  KEY `idx_check_time` (`check_time`),
  KEY `idx_new_status` (`new_status`),
  CONSTRAINT `fk_status_device` FOREIGN KEY (`device_id`) REFERENCES `av_device` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_status_station` FOREIGN KEY (`station_id`) REFERENCES `av_station` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='设备状态历史表';

SET FOREIGN_KEY_CHECKS = 1;

-- ----------------------------
-- 创建视图：用户可操作的设备
-- ----------------------------
CREATE OR REPLACE VIEW `v_user_devices` AS
SELECT 
    u.id as user_id,
    u.username,
    u.real_name,
    d.*,
    s.station_name,
    s.line_name,
    us.permission_level
FROM sys_user u
JOIN sys_user_station us ON u.id = us.user_id
JOIN av_station s ON us.station_id = s.id
JOIN av_device d ON s.id = d.station_id
WHERE u.status = 1 AND s.status = 1;

-- ----------------------------
-- 创建视图：用户可操作的开关
-- ----------------------------
CREATE OR REPLACE VIEW `v_user_switches` AS
SELECT 
    u.id as user_id,
    u.username,
    u.real_name,
    sw.*,
    d.device_name,
    s.station_name,
    us.permission_level
FROM sys_user u
JOIN sys_user_station us ON u.id = us.user_id
JOIN av_station s ON us.station_id = s.id
JOIN av_device d ON s.id = d.station_id
JOIN av_switch sw ON d.id = sw.device_id
WHERE u.status = 1 AND s.status = 1 AND sw.is_enabled = 1;

-- ----------------------------
-- 创建索引优化查询性能
-- ----------------------------
-- 复合索引：按站点和设备类型查询
CREATE INDEX `idx_station_device_type` ON `av_device` (`station_id`, `device_type`);

-- 复合索引：按站点和开关类型查询
CREATE INDEX `idx_station_switch_type` ON `av_switch` (`station_id`, `switch_type`);

-- 复合索引：按用户和操作时间查询日志
CREATE INDEX `idx_user_operate_time` ON `av_operation_log` (`user_id`, `operate_time`);

-- 复合索引：按站点和操作时间查询日志
CREATE INDEX `idx_station_operate_time` ON `av_operation_log` (`station_id`, `operate_time`);

SELECT '优化版数据库表结构创建完成！' as message;
SELECT '主要优化点：' as optimization;
SELECT '1. 用户表增加站点关联字段' as point1;
SELECT '2. 新增用户站点权限表，支持细粒度权限控制' as point2;
SELECT '3. 开关表增加站点ID冗余字段，优化查询性能' as point3;
SELECT '4. 操作日志表增加站点关联，完善审计功能' as point4;
SELECT '5. 新增设备状态历史表，支持状态变更追踪' as point5;
SELECT '6. 创建视图和复合索引，提升查询效率' as point6;