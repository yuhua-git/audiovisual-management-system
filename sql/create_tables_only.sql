-- 视听载体管理系统 - 仅建表脚本
-- 创建数据库
CREATE DATABASE IF NOT EXISTS audiovisual_db DEFAULT CHARSET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE audiovisual_db;

-- 1. 站点信息表
CREATE TABLE IF NOT EXISTS av_station (
    station_id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '站点ID',
    station_name VARCHAR(100) NOT NULL COMMENT '站点名称',
    station_code VARCHAR(50) NOT NULL UNIQUE COMMENT '站点编码',
    line_name VARCHAR(100) COMMENT '线路名称',
    description TEXT COMMENT '站点描述',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_station_code (station_code),
    INDEX idx_line_name (line_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='站点信息表';

-- 2. 设备信息表
CREATE TABLE IF NOT EXISTS av_device (
    device_id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '设备ID',
    device_code VARCHAR(50) NOT NULL UNIQUE COMMENT '设备编码',
    device_name VARCHAR(100) NOT NULL COMMENT '设备名称',
    station_id BIGINT NOT NULL COMMENT '所属站点ID',
    station_name VARCHAR(100) COMMENT '站点名称',
    device_ip VARCHAR(15) NOT NULL COMMENT '设备IP地址',
    device_port INT DEFAULT 8080 COMMENT '设备端口',
    device_type VARCHAR(50) NOT NULL COMMENT '设备类型',
    device_model VARCHAR(100) COMMENT '设备型号',
    device_status TINYINT DEFAULT 0 COMMENT '设备状态：0-离线，1-在线，2-故障',
    serial_port VARCHAR(20) COMMENT '串口号',
    baud_rate INT DEFAULT 9600 COMMENT '波特率',
    data_bits TINYINT DEFAULT 8 COMMENT '数据位',
    stop_bits TINYINT DEFAULT 1 COMMENT '停止位',
    parity VARCHAR(10) DEFAULT 'NONE' COMMENT '校验位',
    description TEXT COMMENT '设备描述',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_device_code (device_code),
    INDEX idx_station_id (station_id),
    INDEX idx_device_ip (device_ip),
    INDEX idx_device_type (device_type),
    INDEX idx_device_status (device_status),
    FOREIGN KEY (station_id) REFERENCES av_station(station_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='设备信息表';

-- 3. 开关信息表
CREATE TABLE IF NOT EXISTS av_switch (
    switch_id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '开关ID',
    switch_name VARCHAR(100) NOT NULL COMMENT '开关名称',
    device_id BIGINT NOT NULL COMMENT '所属设备ID',
    device_name VARCHAR(100) COMMENT '设备名称',
    switch_code VARCHAR(50) NOT NULL COMMENT '开关编码',
    open_command VARCHAR(200) COMMENT '开启指令',
    close_command VARCHAR(200) COMMENT '关闭指令',
    switch_status TINYINT DEFAULT 0 COMMENT '开关状态：0-关闭，1-开启',
    description TEXT COMMENT '开关描述',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_device_id (device_id),
    INDEX idx_switch_code (switch_code),
    INDEX idx_switch_status (switch_status),
    UNIQUE KEY uk_device_switch (device_id, switch_code),
    FOREIGN KEY (device_id) REFERENCES av_device(device_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='开关信息表';

-- 4. 操作日志表
CREATE TABLE IF NOT EXISTS av_operation_log (
    log_id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '日志ID',
    user_id BIGINT COMMENT '操作用户ID',
    username VARCHAR(50) COMMENT '用户名',
    device_id BIGINT COMMENT '设备ID',
    device_name VARCHAR(100) COMMENT '设备名称',
    switch_id BIGINT COMMENT '开关ID',
    switch_name VARCHAR(100) COMMENT '开关名称',
    operation_type VARCHAR(50) NOT NULL COMMENT '操作类型',
    operation_content TEXT COMMENT '操作内容',
    operation_result TINYINT DEFAULT 1 COMMENT '操作结果：0-失败，1-成功',
    failure_reason TEXT COMMENT '失败原因',
    operation_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '操作时间',
    operation_ip VARCHAR(15) COMMENT '操作IP',
    INDEX idx_user_id (user_id),
    INDEX idx_device_id (device_id),
    INDEX idx_switch_id (switch_id),
    INDEX idx_operation_type (operation_type),
    INDEX idx_operation_time (operation_time),
    INDEX idx_operation_result (operation_result)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='操作日志表';

-- 5. 用户表
CREATE TABLE IF NOT EXISTS sys_user (
    user_id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '用户ID',
    username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    password VARCHAR(100) NOT NULL COMMENT '密码',
    real_name VARCHAR(50) COMMENT '真实姓名',
    email VARCHAR(100) COMMENT '邮箱',
    phone VARCHAR(20) COMMENT '手机号',
    status TINYINT DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_username (username),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户表';

-- 6. 角色表
CREATE TABLE IF NOT EXISTS sys_role (
    role_id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '角色ID',
    role_name VARCHAR(50) NOT NULL UNIQUE COMMENT '角色名称',
    role_code VARCHAR(50) NOT NULL UNIQUE COMMENT '角色编码',
    description TEXT COMMENT '角色描述',
    status TINYINT DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_role_code (role_code),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='角色表';

-- 7. 用户角色关联表
CREATE TABLE IF NOT EXISTS sys_user_role (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键ID',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    role_id BIGINT NOT NULL COMMENT '角色ID',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    UNIQUE KEY uk_user_role (user_id, role_id),
    FOREIGN KEY (user_id) REFERENCES sys_user(user_id) ON DELETE CASCADE,
    FOREIGN KEY (role_id) REFERENCES sys_role(role_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户角色关联表';

-- 验证表创建
SHOW TABLES;

-- 查看表结构
DESCRIBE av_station;
DESCRIBE av_device;
DESCRIBE av_switch;
DESCRIBE av_operation_log;
DESCRIBE sys_user;
DESCRIBE sys_role;
DESCRIBE sys_user_role;

SELECT 'Database tables created successfully!' AS message;