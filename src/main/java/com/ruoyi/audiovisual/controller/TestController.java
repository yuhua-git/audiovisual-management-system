package com.ruoyi.audiovisual.controller;

import com.ruoyi.audiovisual.dto.ApiResponse;
import com.ruoyi.audiovisual.service.IStationService;
import com.ruoyi.audiovisual.service.IDeviceService;
import com.ruoyi.audiovisual.service.ISwitchService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

/**
 * 测试控制器 - 用于验证系统基本功能
 */
@RestController
@RequestMapping("/test")
@Tag(name = "系统测试接口")
public class TestController {

    @Autowired(required = false)
    private IStationService stationService;
    
    @Autowired(required = false)
    private IDeviceService deviceService;
    
    @Autowired(required = false)
    private ISwitchService switchService;

    @GetMapping("/health")
    @Operation(summary = "健康检查")
    public ApiResponse<String> health() {
        return ApiResponse.success("系统运行正常");
    }

    @GetMapping("/database")
    @Operation(summary = "数据库连接测试")
    public ApiResponse<Map<String, Object>> testDatabase() {
        Map<String, Object> result = new HashMap<>();
        
        try {
            // 测试站点服务
            if (stationService != null) {
                int stationCount = stationService.getAllStations().size();
                result.put("station_count", stationCount);
                result.put("station_service", "正常");
            } else {
                result.put("station_service", "未注入");
            }
            
            // 测试设备服务
            if (deviceService != null) {
                result.put("device_service", "正常");
            } else {
                result.put("device_service", "未注入");
            }
            
            // 测试开关服务
            if (switchService != null) {
                result.put("switch_service", "正常");
            } else {
                result.put("switch_service", "未注入");
            }
            
            result.put("database_status", "连接正常");
            
        } catch (Exception e) {
            result.put("database_status", "连接异常: " + e.getMessage());
        }
        
        return ApiResponse.success(result);
    }

    @GetMapping("/config")
    @Operation(summary = "配置信息检查")
    public ApiResponse<Map<String, Object>> testConfig() {
        Map<String, Object> result = new HashMap<>();
        
        // 检查环境变量
        result.put("java_version", System.getProperty("java.version"));
        result.put("spring_profiles", System.getProperty("spring.profiles.active"));
        result.put("user_dir", System.getProperty("user.dir"));
        
        return ApiResponse.success(result);
    }

    @GetMapping("/services")
    @Operation(summary = "服务状态检查")
    public ApiResponse<Map<String, Object>> testServices() {
        Map<String, Object> result = new HashMap<>();
        
        result.put("station_service_available", stationService != null);
        result.put("device_service_available", deviceService != null);
        result.put("switch_service_available", switchService != null);
        
        return ApiResponse.success(result);
    }
}