# 视听载体管理系统

## 项目简介

视听载体管理系统是一个基于Spring Boot开发的企业级音视频设备管理平台，主要用于管理和控制分布在不同站点的音视频设备（如摄像头、音响、显示器等）。系统支持设备的远程监控、状态检测、开关控制等功能。

## 技术架构

### 后端技术栈
- **框架**: Spring Boot 2.x
- **数据库**: MySQL 8.0
- **ORM**: MyBatis
- **连接池**: HikariCP
- **API文档**: Swagger 2
- **安全框架**: Apache Shiro
- **日志**: SLF4J + Logback
- **构建工具**: Maven

### 核心功能模块
- 设备管理：设备的增删改查、状态监控、批量导入
- 站点管理：站点信息管理、地理位置定位
- 开关控制：单个/批量开关控制、实时状态获取
- 设备连接：TCP连接池管理、设备通信
- 操作日志：系统操作记录和审计
- 权限管理：基于Shiro的用户认证和授权

## 项目结构

```
src/
└── main/
    ├── java/
    │   └── com/ruoyi/audiovisual/
    │       ├── AudiovisualApplication.java     # 启动类
    │       ├── component/                      # 组件
    │       │   └── DeviceConnectionPool.java   # 设备连接池
    │       ├── config/                         # 配置类
    │       │   ├── CorsConfig.java            # 跨域配置
    │       │   ├── ShiroConfig.java           # 安全配置
    │       │   └── SwaggerConfig.java         # API文档配置
    │       ├── controller/                     # 控制器
    │       │   ├── AuthController.java        # 认证控制器
    │       │   ├── DeviceController.java      # 设备控制器
    │       │   ├── LogController.java         # 日志控制器
    │       │   ├── StationController.java     # 站点控制器
    │       │   └── SwitchController.java      # 开关控制器
    │       ├── domain/                         # 实体类
    │       │   ├── AvDevice.java              # 设备实体
    │       │   ├── AvOperationLog.java        # 操作日志实体
    │       │   ├── AvStation.java             # 站点实体
    │       │   └── AvSwitch.java              # 开关实体
    │       ├── dto/                            # 数据传输对象
    │       │   ├── ApiResponse.java           # 统一响应格式
    │       │   └── PageResult.java            # 分页结果
    │       ├── exception/                      # 异常处理
    │       │   ├── BusinessException.java     # 业务异常
    │       │   └── GlobalExceptionHandler.java # 全局异常处理器
    │       ├── mapper/                         # 数据访问层
    │       │   └── AvDeviceMapper.java        # 设备Mapper
    │       └── service/                        # 服务层
    │           ├── IDeviceService.java        # 设备服务接口
    │           └── impl/                       # 服务实现
    │               └── DeviceServiceImpl.java # 设备服务实现
    └── resources/
        └── application.yml                     # 应用配置文件
```

## 核心功能

### 1. 设备管理
- **设备信息管理**: 支持设备的增删改查操作
- **设备状态监控**: 实时检测设备在线状态
- **批量导入**: 支持Excel文件批量导入设备信息
- **设备分类**: 支持摄像头、音响、显示器等多种设备类型
- **串口参数配置**: 支持波特率、数据位、校验位、停止位等参数设置

### 2. 站点管理
- **站点信息维护**: 站点基本信息管理
- **地理位置**: 支持经纬度定位
- **线路管理**: 站点与线路的关联管理
- **设备关联**: 查看站点下的所有设备

### 3. 开关控制
- **单个控制**: 控制单个开关的开启/关闭
- **批量控制**: 同时控制多个开关
- **状态查询**: 实时获取开关状态
- **设备关联**: 查看设备下的所有开关

### 4. 设备连接管理
- **TCP连接池**: 管理与USR-TCP232-304等设备的TCP连接
- **连接复用**: 避免频繁建立和断开连接
- **超时控制**: 连接超时和读取超时控制
- **异常重试**: 连接失败自动重试机制

## 数据库设计

### 主要数据表
- `av_device`: 设备信息表
- `av_station`: 站点信息表
- `av_switch`: 开关信息表
- `av_operation_log`: 操作日志表

## API接口

系统提供完整的RESTful API接口，支持：
- 设备管理相关接口 (`/api/device/*`)
- 站点管理相关接口 (`/api/station/*`)
- 开关控制相关接口 (`/api/switch/*`)
- 日志查询相关接口 (`/api/log/*`)
- 用户认证相关接口 (`/api/auth/*`)

## 快速开始

### 环境要求
- JDK 8+
- MySQL 8.0+
- Maven 3.6+

### 安装步骤

1. **克隆项目**
   ```bash
   git clone <repository-url>
   cd audiovisual-management-system
   ```

2. **创建数据库**
   ```sql
   CREATE DATABASE audiovisual_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   ```

3. **配置数据库连接**
   
   编辑 `src/main/resources/application.yml` 文件，修改数据库连接信息：
   ```yaml
   spring:
     datasource:
       url: jdbc:mysql://localhost:3306/audiovisual_db?useUnicode=true&characterEncoding=utf8&zeroDateTimeBehavior=convertToNull&useSSL=false&serverTimezone=Asia/Shanghai
       username: your_username
       password: your_password
   ```

4. **创建Maven项目文件**
   
   在项目根目录创建 `pom.xml` 文件（参考依赖配置）

5. **编译和运行**
   ```bash
   mvn clean compile
   mvn spring-boot:run
   ```

6. **访问系统**
   - 应用地址: http://localhost:8080
   - API文档: http://localhost:8080/swagger-ui.html

## 配置说明

### 应用配置
- **端口配置**: 默认8080端口
- **数据库配置**: MySQL连接池配置
- **日志配置**: 日志级别和输出文件配置
- **设备连接配置**: 设备连接超时和重试配置

### 设备连接配置
```yaml
device:
  connection:
    max-retry: 3          # 最大重试次数
    connect-timeout: 3000 # 连接超时时间(ms)
    read-timeout: 1000    # 读取超时时间(ms)
```

## 开发指南

### 代码规范
- 使用Lombok简化代码
- 统一使用ApiResponse包装返回结果
- 使用Swagger注解生成API文档
- 异常统一通过GlobalExceptionHandler处理

### 扩展开发
1. **添加新的设备类型**: 在AvDevice实体中扩展deviceType字段
2. **添加新的控制命令**: 在DeviceConnectionPool中扩展sendCommand方法
3. **添加新的业务模块**: 按照现有的Controller-Service-Mapper架构添加

## 部署说明

### 生产环境部署
1. 修改生产环境配置
2. 打包应用: `mvn clean package`
3. 运行jar包: `java -jar target/audiovisual-management-system.jar`

### Docker部署
```dockerfile
FROM openjdk:8-jre-alpine
COPY target/audiovisual-management-system.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app.jar"]
```

## 注意事项

1. **设备连接**: 确保设备网络可达，防火墙已开放相应端口
2. **数据库**: 建议使用连接池，避免连接数过多
3. **日志**: 生产环境建议调整日志级别为INFO或WARN
4. **安全**: 生产环境请修改默认密码和密钥

## 许可证

本项目采用 MIT 许可证，详情请参阅 LICENSE 文件。

## 联系方式

如有问题或建议，请联系开发团队：dev@example.com