# 数据库SQL文件说明

本目录包含视听载体管理系统的数据库相关SQL文件，用于创建数据库表结构和插入测试数据。

## 文件说明

### 1. schema.sql
- **用途**: 数据库表结构定义
- **内容**: 包含所有业务表和系统表的建表语句
- **表结构**:
  - `av_station`: 站点信息表
  - `av_device`: 设备信息表
  - `av_switch`: 开关信息表
  - `av_operation_log`: 操作日志表
  - `sys_user`: 用户表
  - `sys_role`: 角色表
  - `sys_user_role`: 用户角色关联表

### 2. test_data.sql
- **用途**: 测试数据插入
- **内容**: 包含各个表的示例数据
- **数据量**:
  - 用户: 3个（admin, operator, viewer）
  - 角色: 3个（管理员、操作员、查看员）
  - 站点: 5个
  - 设备: 10个
  - 开关: 13个
  - 操作日志: 15条

### 3. init_database.sql
- **用途**: 一键初始化数据库
- **内容**: 创建数据库 + 建表语句 + 验证脚本
- **特点**: 可以一次性完成数据库的基础搭建

## 使用方法

### 方法一：分步执行（推荐）

1. **连接MySQL数据库**
   ```bash
   mysql -u root -p
   ```

2. **创建数据库**
   ```sql
   CREATE DATABASE audiovisual_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   USE audiovisual_db;
   ```

3. **执行建表脚本**
   ```sql
   SOURCE /path/to/audiovisual-management-system/sql/schema.sql;
   ```

4. **插入测试数据**
   ```sql
   SOURCE /path/to/audiovisual-management-system/sql/test_data.sql;
   ```

### 方法二：一键初始化

1. **连接MySQL数据库**
   ```bash
   mysql -u root -p
   ```

2. **执行初始化脚本**
   ```sql
   SOURCE /path/to/audiovisual-management-system/sql/init_database.sql;
   ```

3. **插入测试数据**
   ```sql
   SOURCE /path/to/audiovisual-management-system/sql/test_data.sql;
   ```

### 方法三：命令行执行

```bash
# 进入项目目录
cd /path/to/audiovisual-management-system

# 执行初始化脚本
mysql -u root -p < sql/init_database.sql

# 插入测试数据
mysql -u root -p audiovisual_db < sql/test_data.sql
```

## 数据库配置

执行SQL脚本后，需要在应用配置文件中配置数据库连接信息：

```yaml
# application.yml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/audiovisual_db?useUnicode=true&characterEncoding=utf8&zeroDateTimeBehavior=convertToNull&useSSL=false&serverTimezone=Asia/Shanghai
    username: root
    password: your_password
```

## 测试账号

系统预置了以下测试账号（密码均为：123456）：

| 用户名 | 角色 | 权限说明 |
|--------|------|----------|
| admin | 系统管理员 | 拥有所有权限 |
| operator | 设备操作员 | 可以操作设备和开关 |
| viewer | 查看员 | 只能查看设备信息 |

## 数据验证

执行完SQL脚本后，可以通过以下查询验证数据是否正确插入：

```sql
-- 查看各表数据量
SELECT 'sys_user' as table_name, COUNT(*) as count FROM sys_user
UNION ALL
SELECT 'av_station' as table_name, COUNT(*) as count FROM av_station
UNION ALL
SELECT 'av_device' as table_name, COUNT(*) as count FROM av_device
UNION ALL
SELECT 'av_switch' as table_name, COUNT(*) as count FROM av_switch
UNION ALL
SELECT 'av_operation_log' as table_name, COUNT(*) as count FROM av_operation_log;

-- 查看设备状态分布
SELECT 
    CASE status 
        WHEN 0 THEN '离线' 
        WHEN 1 THEN '在线' 
        ELSE '未知' 
    END as device_status,
    COUNT(*) as count
FROM av_device 
GROUP BY status;
```

## 注意事项

1. **字符集**: 所有表都使用utf8mb4字符集，支持emoji和特殊字符
2. **外键约束**: 设置了适当的外键约束，确保数据完整性
3. **索引优化**: 为常用查询字段创建了索引，提高查询性能
4. **时间字段**: 使用了自动更新的时间戳字段
5. **密码加密**: 用户密码使用BCrypt加密存储

## 故障排除

### 常见问题

1. **字符集问题**
   ```sql
   -- 检查数据库字符集
   SHOW CREATE DATABASE audiovisual_db;
   
   -- 如果字符集不正确，重新创建
   DROP DATABASE audiovisual_db;
   CREATE DATABASE audiovisual_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   ```

2. **外键约束错误**
   ```sql
   -- 临时禁用外键检查
   SET FOREIGN_KEY_CHECKS = 0;
   -- 执行SQL语句
   SET FOREIGN_KEY_CHECKS = 1;
   ```

3. **权限问题**
   ```sql
   -- 确保用户有足够权限
   GRANT ALL PRIVILEGES ON audiovisual_db.* TO 'your_user'@'localhost';
   FLUSH PRIVILEGES;
   ```

## 数据库维护

### 备份数据库
```bash
mysqldump -u root -p audiovisual_db > audiovisual_db_backup.sql
```

### 恢复数据库
```bash
mysql -u root -p audiovisual_db < audiovisual_db_backup.sql
```

### 清理测试数据
```sql
-- 清理操作日志（保留表结构）
TRUNCATE TABLE av_operation_log;

-- 清理开关数据
DELETE FROM av_switch;

-- 清理设备数据
DELETE FROM av_device;

-- 清理站点数据
DELETE FROM av_station;
```