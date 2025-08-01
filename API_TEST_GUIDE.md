# API 接口测试指南

## 当前状态分析

根据测试结果，系统存在Shiro权限控制导致的302重定向问题。以下提供多种测试方案：

## 方案一：使用测试控制器（推荐）

我已经创建了 `TestController.java`，提供无需认证的测试接口：

### 1. 重新编译并启动服务
```bash
# 重新编译
mvn clean compile

# 启动服务
mvn spring-boot:run
```

### 2. 测试基本功能
```bash
# 健康检查
curl http://localhost:8080/audiovisual/test/health

# 数据库连接测试
curl http://localhost:8080/audiovisual/test/database

# 服务状态检查
curl http://localhost:8080/audiovisual/test/services

# 配置信息检查
curl http://localhost:8080/audiovisual/test/config
```

## 方案二：通过登录获取认证

### 1. 先登录获取Session
```bash
# 登录获取Cookie
curl -c cookies.txt -X POST \
  http://localhost:8080/audiovisual/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "username": "admin",
    "password": "admin123"
  }'
```

### 2. 使用Cookie访问API
```bash
# 使用Cookie访问站点列表
curl -b cookies.txt http://localhost:8080/audiovisual/api/station/list

# 使用Cookie访问设备列表
curl -b cookies.txt http://localhost:8080/audiovisual/api/device/list

# 使用Cookie访问开关列表
curl -b cookies.txt http://localhost:8080/audiovisual/api/switch/list
```

## 方案三：临时禁用Shiro认证

### 1. 修改ShiroConfig.java
在 `filterChainDefinitionMap` 中添加：
```java
filterChainDefinitionMap.put("/api/**", "anon");
```

### 2. 重启服务后测试
```bash
# 测试站点接口
curl http://localhost:8080/audiovisual/api/station/list

# 测试设备接口
curl http://localhost:8080/audiovisual/api/device/list

# 测试开关接口
curl http://localhost:8080/audiovisual/api/switch/list
```

## 方案四：使用Postman或其他工具

### 1. 导入API集合
创建Postman集合，包含以下请求：

- **登录**: POST `/api/auth/login`
- **站点列表**: GET `/api/station/list`
- **设备列表**: GET `/api/device/list`
- **开关列表**: GET `/api/switch/list`
- **设备控制**: POST `/api/device/{id}/control`
- **开关控制**: POST `/api/switch/{id}/control`

### 2. 设置环境变量
```
baseUrl: http://localhost:8080/audiovisual
```

## 数据验证检查

### 1. 检查数据库数据
```sql
-- 检查站点数据
SELECT COUNT(*) FROM av_station;
SELECT * FROM av_station LIMIT 5;

-- 检查设备数据
SELECT COUNT(*) FROM av_device;
SELECT * FROM av_device LIMIT 5;

-- 检查开关数据
SELECT COUNT(*) FROM av_switch;
SELECT * FROM av_switch LIMIT 5;

-- 检查用户数据
SELECT COUNT(*) FROM sys_user;
SELECT username, station_name FROM sys_user;
```

### 2. 验证关联关系
```sql
-- 检查设备与站点关联
SELECT 
    s.station_name,
    COUNT(d.device_id) as device_count
FROM av_station s
LEFT JOIN av_device d ON s.station_id = d.station_id
GROUP BY s.station_id, s.station_name;

-- 检查开关与设备关联
SELECT 
    d.device_name,
    COUNT(sw.switch_id) as switch_count
FROM av_device d
LEFT JOIN av_switch sw ON d.device_id = sw.device_id
GROUP BY d.device_id, d.device_name;
```

## 常见问题解决

### 1. 302重定向问题
- **原因**: Shiro权限控制拦截
- **解决**: 使用方案一的测试控制器或方案二的登录认证

### 2. 404错误
- **原因**: 路径不正确或服务未启动
- **解决**: 检查服务状态和URL路径

### 3. 500内部错误
- **原因**: 数据库连接问题或代码异常
- **解决**: 检查日志文件和数据库连接

### 4. 数据为空
- **原因**: 测试数据未正确导入
- **解决**: 重新执行SQL脚本导入数据

## 推荐测试流程

1. **首先使用方案一**：测试基本功能和数据库连接
2. **然后使用方案二**：测试完整的API功能
3. **最后进行数据验证**：确保数据正确性和完整性

## 测试数据说明

系统包含以下测试数据：
- **5个站点**: 主控室、演播厅A、演播厅B、录音室、监控室
- **7个用户**: 包含不同权限级别
- **12个设备**: 分布在各个站点
- **15个开关**: 关联到各个设备
- **完整的权限关系**: 用户-角色-站点关联

通过以上方案，您可以全面测试系统的API接口功能。