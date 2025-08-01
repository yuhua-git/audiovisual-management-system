-- 视听载体管理系统优化版测试数据脚本
-- 创建时间: 2024-01-01
-- 说明: 基于优化表结构的测试数据，包含站点关联关系

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- 1. 插入站点数据 (基础数据)
-- ----------------------------
INSERT INTO `av_station` (`id`, `station_name`, `station_code`, `line_id`, `line_name`, `location`, `latitude`, `longitude`, `contact_person`, `contact_phone`, `status`, `description`) VALUES
(1, '总部大楼站点', 'ST001', 1, '主线路', '北京市朝阳区建国门外大街1号', 39.906217, 116.434354, '张三', '13800138000', 1, '位于总部大楼一层的音视频设备站点'),
(2, '分公司站点', 'ST002', 1, '主线路', '上海市浦东新区陆家嘴环路1000号', 31.235929, 121.506191, '李四', '13800138001', 1, '分公司办公楼的音视频设备站点'),
(3, '会议中心站点', 'ST003', 2, '会议线路', '广州市天河区珠江新城花城大道85号', 23.120049, 113.331418, '王五', '13800138002', 1, '专门用于会议的音视频设备站点'),
(4, '培训中心站点', 'ST004', 2, '会议线路', '深圳市南山区科技园南区深南大道9988号', 22.540503, 113.934528, '赵六', '13800138003', 1, '培训中心的音视频设备站点'),
(5, '展示厅站点', 'ST005', 3, '展示线路', '杭州市西湖区文三路90号', 30.274085, 120.118287, '钱七', '13800138004', 1, '产品展示厅的音视频设备站点');

-- ----------------------------
-- 2. 插入角色数据 (增加数据权限字段)
-- ----------------------------
INSERT INTO `sys_role` (`id`, `role_name`, `role_code`, `description`, `data_scope`, `status`) VALUES
(1, '系统管理员', 'ADMIN', '拥有系统所有权限，可管理所有站点', 1, 1),
(2, '站点管理员', 'STATION_ADMIN', '可管理指定站点的所有设备和用户', 2, 1),
(3, '设备操作员', 'OPERATOR', '可以操作指定站点的设备和开关', 2, 1),
(4, '设备查看员', 'VIEWER', '只能查看指定站点的设备信息', 2, 1),
(5, '维护工程师', 'ENGINEER', '负责设备维护和故障处理', 2, 1);

-- ----------------------------
-- 3. 插入用户数据 (增加站点关联)
-- ----------------------------
INSERT INTO `sys_user` (`id`, `username`, `password`, `real_name`, `email`, `phone`, `station_id`, `station_name`, `department`, `position`, `status`) VALUES
(1, 'admin', '$2a$10$7JB720yubVSOfvVWbfXCOOAlYqTgBRH4XfcbPKmGxCfHuMUd1hyH.', '系统管理员', 'admin@example.com', '13800138000', NULL, NULL, '信息技术部', '系统管理员', 1),
(2, 'station1_admin', '$2a$10$7JB720yubVSOfvVWbfXCOOAlYqTgBRH4XfcbPKmGxCfHuMUd1hyH.', '总部站点管理员', 'station1@example.com', '13800138001', 1, '总部大楼站点', '运营部', '站点管理员', 1),
(3, 'station2_admin', '$2a$10$7JB720yubVSOfvVWbfXCOOAlYqTgBRH4XfcbPKmGxCfHuMUd1hyH.', '分公司站点管理员', 'station2@example.com', '13800138002', 2, '分公司站点', '运营部', '站点管理员', 1),
(4, 'operator1', '$2a$10$7JB720yubVSOfvVWbfXCOOAlYqTgBRH4XfcbPKmGxCfHuMUd1hyH.', '总部操作员', 'operator1@example.com', '13800138003', 1, '总部大楼站点', '技术部', '设备操作员', 1),
(5, 'operator2', '$2a$10$7JB720yubVSOfvVWbfXCOOAlYqTgBRH4XfcbPKmGxCfHuMUd1hyH.', '分公司操作员', 'operator2@example.com', '13800138004', 2, '分公司站点', '技术部', '设备操作员', 1),
(6, 'viewer1', '$2a$10$7JB720yubVSOfvVWbfXCOOAlYqTgBRH4XfcbPKmGxCfHuMUd1hyH.', '会议中心查看员', 'viewer1@example.com', '13800138005', 3, '会议中心站点', '行政部', '设备查看员', 1),
(7, 'engineer1', '$2a$10$7JB720yubVSOfvVWbfXCOOAlYqTgBRH4XfcbPKmGxCfHuMUd1hyH.', '维护工程师', 'engineer1@example.com', '13800138006', NULL, NULL, '技术部', '维护工程师', 1);

-- ----------------------------
-- 4. 插入用户角色关联数据
-- ----------------------------
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES
(1, 1),  -- admin -> 系统管理员
(2, 2),  -- station1_admin -> 站点管理员
(3, 2),  -- station2_admin -> 站点管理员
(4, 3),  -- operator1 -> 设备操作员
(5, 3),  -- operator2 -> 设备操作员
(6, 4),  -- viewer1 -> 设备查看员
(7, 5);  -- engineer1 -> 维护工程师

-- ----------------------------
-- 5. 插入用户站点权限数据 (新增表)
-- ----------------------------
INSERT INTO `sys_user_station` (`user_id`, `station_id`, `permission_level`) VALUES
-- 系统管理员拥有所有站点的管理权限
(1, 1, 3), (1, 2, 3), (1, 3, 3), (1, 4, 3), (1, 5, 3),
-- 站点管理员拥有对应站点的管理权限
(2, 1, 3),  -- 总部站点管理员
(3, 2, 3),  -- 分公司站点管理员
-- 操作员拥有对应站点的操作权限
(4, 1, 2),  -- 总部操作员
(5, 2, 2),  -- 分公司操作员
-- 查看员拥有对应站点的查看权限
(6, 3, 1),  -- 会议中心查看员
-- 维护工程师拥有多个站点的操作权限
(7, 1, 2), (7, 2, 2), (7, 3, 2), (7, 4, 2), (7, 5, 2);

-- ----------------------------
-- 6. 插入设备数据 (优化版)
-- ----------------------------
INSERT INTO `av_device` (`id`, `device_code`, `device_name`, `station_id`, `station_name`, `ip`, `port`, `device_type`, `model`, `manufacturer`, `serial_number`, `purchase_date`, `warranty_date`, `status`, `baud_rate`, `data_bits`, `parity`, `stop_bits`, `location_detail`, `responsible_person`, `description`) VALUES
(1, 'DEV001', '总部会议室摄像头', 1, '总部大楼站点', '192.168.1.100', 8080, 1, 'USR-TCP232-304', 'USR', 'USR20240001', '2024-01-01', '2027-01-01', 1, 9600, 8, 0, 1, '一层会议室A', '张三', '用于总部会议室的高清摄像头'),
(2, 'DEV002', '总部音响系统', 1, '总部大楼站点', '192.168.1.101', 8080, 2, 'YAMAHA-MG12XU', 'YAMAHA', 'YMH20240001', '2024-01-01', '2027-01-01', 1, 9600, 8, 0, 1, '一层会议室A', '张三', '总部会议室音响系统'),
(3, 'DEV003', '总部显示器', 1, '总部大楼站点', '192.168.1.102', 8080, 3, 'SAMSUNG-UE55', 'SAMSUNG', 'SAM20240001', '2024-01-01', '2027-01-01', 0, 9600, 8, 0, 1, '一层会议室A', '张三', '总部会议室大屏显示器'),
(4, 'DEV004', '分公司摄像头', 2, '分公司站点', '192.168.2.100', 8080, 1, 'HIKVISION-DS', 'HIKVISION', 'HIK20240001', '2024-01-01', '2027-01-01', 1, 9600, 8, 0, 1, '二层会议室B', '李四', '分公司会议室摄像头'),
(5, 'DEV005', '分公司音响', 2, '分公司站点', '192.168.2.101', 8080, 2, 'BOSE-SoundLink', 'BOSE', 'BOS20240001', '2024-01-01', '2027-01-01', 1, 9600, 8, 0, 1, '二层会议室B', '李四', '分公司音响设备'),
(6, 'DEV006', '会议中心摄像头1', 3, '会议中心站点', '192.168.3.100', 8080, 1, 'SONY-FDR-AX100', 'SONY', 'SON20240001', '2024-01-01', '2027-01-01', 1, 9600, 8, 0, 1, '大会议厅', '王五', '会议中心主摄像头'),
(7, 'DEV007', '会议中心摄像头2', 3, '会议中心站点', '192.168.3.101', 8080, 1, 'SONY-FDR-AX100', 'SONY', 'SON20240002', '2024-01-01', '2027-01-01', 1, 9600, 8, 0, 1, '大会议厅', '王五', '会议中心副摄像头'),
(8, 'DEV008', '会议中心音响', 3, '会议中心站点', '192.168.3.102', 8080, 2, 'JBL-EON615', 'JBL', 'JBL20240001', '2024-01-01', '2027-01-01', 0, 9600, 8, 0, 1, '大会议厅', '王五', '会议中心专业音响'),
(9, 'DEV009', '培训中心投影仪', 4, '培训中心站点', '192.168.4.100', 8080, 4, 'EPSON-EB-2247U', 'EPSON', 'EPS20240001', '2024-01-01', '2027-01-01', 1, 9600, 8, 0, 1, '培训室1', '赵六', '培训中心投影设备'),
(10, 'DEV010', '展示厅LED屏', 5, '展示厅站点', '192.168.5.100', 8080, 5, 'LEDMAN-P2.5', 'LEDMAN', 'LED20240001', '2024-01-01', '2027-01-01', 1, 9600, 8, 0, 1, '产品展示区', '钱七', '展示厅LED大屏'),
(11, 'DEV011', '总部备用摄像头', 1, '总部大楼站点', '192.168.1.103', 8080, 1, 'HIKVISION-DS2', 'HIKVISION', 'HIK20240002', '2024-01-01', '2027-01-01', 0, 9600, 8, 0, 1, '一层会议室B', '张三', '总部备用会议室摄像头'),
(12, 'DEV012', '分公司投影仪', 2, '分公司站点', '192.168.2.102', 8080, 4, 'BENQ-MW632ST', 'BENQ', 'BEN20240001', '2024-01-01', '2027-01-01', 1, 9600, 8, 0, 1, '二层培训室', '李四', '分公司培训室投影仪');

-- ----------------------------
-- 7. 插入开关数据 (优化版，增加station_id)
-- ----------------------------
INSERT INTO `av_switch` (`id`, `switch_name`, `device_id`, `device_name`, `station_id`, `switch_code`, `switch_type`, `control_cmd_on`, `control_cmd_off`, `status`, `is_enabled`, `sort_order`, `description`) VALUES
(1, '摄像头电源开关', 1, '总部会议室摄像头', 1, 'SW001', 1, 'POWER_ON', 'POWER_OFF', 1, 1, 1, '控制摄像头电源的开关'),
(2, '摄像头录制开关', 1, '总部会议室摄像头', 1, 'SW002', 2, 'REC_START', 'REC_STOP', 0, 1, 2, '控制摄像头录制功能'),
(3, '音响电源开关', 2, '总部音响系统', 1, 'SW003', 1, 'AUD_ON', 'AUD_OFF', 1, 1, 1, '控制音响系统电源'),
(4, '音响静音开关', 2, '总部音响系统', 1, 'SW004', 2, 'MUTE_OFF', 'MUTE_ON', 0, 1, 2, '控制音响静音功能'),
(5, '显示器电源开关', 3, '总部显示器', 1, 'SW005', 1, 'DISP_ON', 'DISP_OFF', 0, 1, 1, '控制显示器电源'),
(6, '显示器信号切换', 3, '总部显示器', 1, 'SW006', 3, 'INPUT_HDMI1', 'INPUT_HDMI2', 1, 1, 2, '切换显示器输入信号'),
(7, '分公司摄像头电源', 4, '分公司摄像头', 2, 'SW007', 1, 'CAM_ON', 'CAM_OFF', 1, 1, 1, '分公司摄像头电源控制'),
(8, '分公司音响电源', 5, '分公司音响', 2, 'SW008', 1, 'SPEAKER_ON', 'SPEAKER_OFF', 1, 1, 1, '分公司音响电源控制'),
(9, '会议中心主摄像头', 6, '会议中心摄像头1', 3, 'SW009', 1, 'MAIN_CAM_ON', 'MAIN_CAM_OFF', 1, 1, 1, '会议中心主摄像头控制'),
(10, '会议中心副摄像头', 7, '会议中心摄像头2', 3, 'SW010', 1, 'SUB_CAM_ON', 'SUB_CAM_OFF', 1, 1, 2, '会议中心副摄像头控制'),
(11, '投影仪电源', 9, '培训中心投影仪', 4, 'SW011', 1, 'PROJ_ON', 'PROJ_OFF', 1, 1, 1, '培训中心投影仪电源控制'),
(12, 'LED屏电源', 10, '展示厅LED屏', 5, 'SW012', 1, 'LED_ON', 'LED_OFF', 1, 1, 1, '展示厅LED屏电源控制'),
(13, 'LED屏亮度调节', 10, '展示厅LED屏', 5, 'SW013', 2, 'BRIGHT_UP', 'BRIGHT_DOWN', 0, 1, 2, 'LED屏亮度调节控制'),
(14, '备用摄像头电源', 11, '总部备用摄像头', 1, 'SW014', 1, 'BACKUP_CAM_ON', 'BACKUP_CAM_OFF', 0, 1, 3, '总部备用摄像头电源控制'),
(15, '分公司投影仪电源', 12, '分公司投影仪', 2, 'SW015', 1, 'PROJ2_ON', 'PROJ2_OFF', 1, 1, 2, '分公司投影仪电源控制');

-- ----------------------------
-- 8. 插入操作日志数据 (优化版，增加station_id)
-- ----------------------------
INSERT INTO `av_operation_log` (`id`, `user_id`, `username`, `station_id`, `station_name`, `device_id`, `device_name`, `switch_id`, `switch_name`, `operation_type`, `operation_content`, `operation_params`, `result`, `fail_reason`, `response_time`, `operate_time`, `operate_ip`, `user_agent`) VALUES
(1, 1, 'admin', 1, '总部大楼站点', 1, '总部会议室摄像头', 1, '摄像头电源开关', 1, '开启摄像头电源', '{"command":"POWER_ON","timeout":3000}', 1, NULL, 1200, '2024-01-01 09:00:00', '192.168.1.10', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)'),
(2, 4, 'operator1', 1, '总部大楼站点', 1, '总部会议室摄像头', 2, '摄像头录制开关', 1, '开始录制', '{"command":"REC_START","quality":"HD"}', 1, NULL, 800, '2024-01-01 09:05:00', '192.168.1.11', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)'),
(3, 4, 'operator1', 1, '总部大楼站点', 2, '总部音响系统', 3, '音响电源开关', 1, '开启音响系统', '{"command":"AUD_ON","volume":50}', 1, NULL, 1500, '2024-01-01 09:10:00', '192.168.1.11', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)'),
(4, 2, 'station1_admin', 1, '总部大楼站点', 3, '总部显示器', 5, '显示器电源开关', 1, '开启显示器', '{"command":"DISP_ON"}', 0, '设备离线', 5000, '2024-01-01 09:15:00', '192.168.1.12', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)'),
(5, 1, 'admin', 2, '分公司站点', 4, '分公司摄像头', 7, '分公司摄像头电源', 1, '开启分公司摄像头', '{"command":"CAM_ON"}', 1, NULL, 1100, '2024-01-01 10:00:00', '192.168.1.10', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)'),
(6, 5, 'operator2', 2, '分公司站点', 5, '分公司音响', 8, '分公司音响电源', 1, '开启分公司音响', '{"command":"SPEAKER_ON"}', 1, NULL, 900, '2024-01-01 10:05:00', '192.168.2.10', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)'),
(7, 6, 'viewer1', 3, '会议中心站点', 6, '会议中心摄像头1', 9, '会议中心主摄像头', 3, '查询摄像头状态', '{"command":"STATUS_CHECK"}', 1, NULL, 500, '2024-01-01 11:00:00', '192.168.3.10', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)'),
(8, 3, 'station2_admin', 2, '分公司站点', 12, '分公司投影仪', 15, '分公司投影仪电源', 1, '开启投影仪', '{"command":"PROJ2_ON"}', 1, NULL, 1300, '2024-01-01 11:05:00', '192.168.2.11', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)'),
(9, 7, 'engineer1', 3, '会议中心站点', 8, '会议中心音响', NULL, NULL, 3, '查询音响设备状态', '{"command":"DEVICE_STATUS"}', 0, '网络连接超时', 8000, '2024-01-01 11:10:00', '192.168.3.11', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)'),
(10, 1, 'admin', 4, '培训中心站点', 9, '培训中心投影仪', 11, '投影仪电源', 1, '开启投影仪', '{"command":"PROJ_ON"}', 1, NULL, 1400, '2024-01-01 14:00:00', '192.168.1.10', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)'),
(11, 1, 'admin', 5, '展示厅站点', 10, '展示厅LED屏', 12, 'LED屏电源', 1, '开启LED屏', '{"command":"LED_ON"}', 1, NULL, 1600, '2024-01-01 14:30:00', '192.168.1.10', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)'),
(12, 1, 'admin', 5, '展示厅站点', 10, '展示厅LED屏', 13, 'LED屏亮度调节', 1, '调高LED屏亮度', '{"command":"BRIGHT_UP","level":80}', 1, NULL, 700, '2024-01-01 14:35:00', '192.168.1.10', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)'),
(13, 4, 'operator1', 1, '总部大楼站点', 1, '总部会议室摄像头', 2, '摄像头录制开关', 2, '停止录制', '{"command":"REC_STOP"}', 1, NULL, 600, '2024-01-01 17:00:00', '192.168.1.11', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)'),
(14, 4, 'operator1', 1, '总部大楼站点', 2, '总部音响系统', 4, '音响静音开关', 1, '取消静音', '{"command":"MUTE_OFF"}', 1, NULL, 400, '2024-01-01 17:05:00', '192.168.1.11', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)'),
(15, 6, 'viewer1', 3, '会议中心站点', 7, '会议中心摄像头2', NULL, NULL, 3, '查询设备状态', '{"command":"DEVICE_STATUS"}', 1, NULL, 450, '2024-01-01 18:00:00', '192.168.3.10', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)');

-- ----------------------------
-- 9. 插入设备状态历史数据 (新增表)
-- ----------------------------
INSERT INTO `av_device_status_history` (`device_id`, `station_id`, `old_status`, `new_status`, `change_reason`, `check_time`) VALUES
(1, 1, 0, 1, '设备启动', '2024-01-01 08:30:00'),
(2, 1, 0, 1, '设备启动', '2024-01-01 08:31:00'),
(3, 1, 1, 0, '网络连接中断', '2024-01-01 09:14:00'),
(4, 2, 0, 1, '设备启动', '2024-01-01 09:45:00'),
(5, 2, 0, 1, '设备启动', '2024-01-01 09:46:00'),
(6, 3, 0, 1, '设备启动', '2024-01-01 10:15:00'),
(7, 3, 0, 1, '设备启动', '2024-01-01 10:16:00'),
(8, 3, 1, 0, '设备故障', '2024-01-01 11:08:00'),
(9, 4, 0, 1, '设备启动', '2024-01-01 13:30:00'),
(10, 5, 0, 1, '设备启动', '2024-01-01 14:00:00'),
(11, 1, NULL, 0, '初始状态', '2024-01-01 08:00:00'),
(12, 2, 0, 1, '设备启动', '2024-01-01 10:30:00');

SET FOREIGN_KEY_CHECKS = 1;

-- ----------------------------
-- 数据统计查询
-- ----------------------------
-- 查看各表数据量
SELECT 'av_station' as table_name, COUNT(*) as count FROM av_station
UNION ALL
SELECT 'sys_user' as table_name, COUNT(*) as count FROM sys_user
UNION ALL
SELECT 'sys_role' as table_name, COUNT(*) as count FROM sys_role
UNION ALL
SELECT 'sys_user_role' as table_name, COUNT(*) as count FROM sys_user_role
UNION ALL
SELECT 'sys_user_station' as table_name, COUNT(*) as count FROM sys_user_station
UNION ALL
SELECT 'av_device' as table_name, COUNT(*) as count FROM av_device
UNION ALL
SELECT 'av_switch' as table_name, COUNT(*) as count FROM av_switch
UNION ALL
SELECT 'av_operation_log' as table_name, COUNT(*) as count FROM av_operation_log
UNION ALL
SELECT 'av_device_status_history' as table_name, COUNT(*) as count FROM av_device_status_history;

-- 查看用户站点权限分布
SELECT 
    u.username,
    u.real_name,
    s.station_name,
    CASE us.permission_level 
        WHEN 1 THEN '查看' 
        WHEN 2 THEN '操作' 
        WHEN 3 THEN '管理' 
        ELSE '未知' 
    END as permission_name
FROM sys_user_station us
JOIN sys_user u ON us.user_id = u.id
JOIN av_station s ON us.station_id = s.id
ORDER BY u.username, s.station_name;

-- 查看各站点设备状态分布
SELECT 
    s.station_name,
    CASE d.status 
        WHEN 0 THEN '离线' 
        WHEN 1 THEN '在线' 
        WHEN 2 THEN '故障'
        WHEN 3 THEN '维护中'
        ELSE '未知' 
    END as device_status,
    COUNT(*) as count
FROM av_station s
LEFT JOIN av_device d ON s.id = d.station_id
GROUP BY s.station_name, d.status
ORDER BY s.station_name, d.status;

-- 查看各站点开关类型分布
SELECT 
    s.station_name,
    CASE sw.switch_type 
        WHEN 1 THEN '电源开关' 
        WHEN 2 THEN '功能开关' 
        WHEN 3 THEN '模式切换' 
        ELSE '其他' 
    END as switch_type_name,
    COUNT(*) as count
FROM av_station s
JOIN av_device d ON s.id = d.station_id
JOIN av_switch sw ON d.id = sw.device_id
GROUP BY s.station_name, sw.switch_type
ORDER BY s.station_name, sw.switch_type;

SELECT '优化版测试数据导入完成！' as message;
SELECT '数据特点：' as features;
SELECT '1. 5个站点，7个用户，12个设备，15个开关' as data_summary;
SELECT '2. 完整的用户-站点权限关联关系' as permission_feature;
SELECT '3. 设备状态历史记录追踪' as history_feature;
SELECT '4. 详细的操作日志审计信息' as audit_feature;
SELECT '5. 支持基于站点的权限控制查询' as query_feature;