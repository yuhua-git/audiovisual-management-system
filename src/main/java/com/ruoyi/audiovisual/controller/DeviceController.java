package com.ruoyi.audiovisual.controller;

import com.ruoyi.audiovisual.domain.AvDevice;
import com.ruoyi.audiovisual.dto.ApiResponse;
import com.ruoyi.audiovisual.dto.PageResult;
import com.ruoyi.audiovisual.service.IDeviceService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;
import java.util.Map;

/**
 * 设备控制器
 */
@RestController
@RequestMapping("/api/device")
@Tag(name = "设备管理接口", description = "设备管理相关接口")
public class DeviceController {

    @Autowired
    private IDeviceService deviceService;

    @GetMapping("/list")
    @Operation(summary = "获取设备列表", description = "支持分页和条件查询")
    public ApiResponse<PageResult<AvDevice>> getDeviceList(
        @Parameter(description = "页码", example = "1") @RequestParam(defaultValue = "1") int pageNum,
        @Parameter(description = "每页条数", example = "10") @RequestParam(defaultValue = "10") int pageSize,
        @Parameter(description = "站点ID") @RequestParam(required = false) Long stationId,
        @Parameter(description = "设备名称") @RequestParam(required = false) String deviceName,
        @Parameter(description = "设备状态") @RequestParam(required = false) Integer status) {
        PageResult<AvDevice> pageResult = deviceService.getDeviceList(pageNum, pageSize, stationId, deviceName, status);
        return ApiResponse.success(pageResult);
    }

    @GetMapping("/{id}")
    @Operation(summary = "获取设备详情")
    public ApiResponse<AvDevice> getDeviceById(
        @Parameter(description = "设备ID", required = true) @PathVariable Long id) {
        AvDevice device = deviceService.getDeviceById(id);
        return ApiResponse.success(device);
    }

    @PostMapping
    @Operation(summary = "新增设备")
    public ApiResponse<Boolean> addDevice(
        @Parameter(description = "设备信息", required = true) @RequestBody AvDevice device) {
        boolean success = deviceService.addDevice(device);
        return ApiResponse.success(success);
    }

    @PutMapping
    @Operation(summary = "更新设备")
    public ApiResponse<Boolean> updateDevice(
        @Parameter(description = "设备信息", required = true) @RequestBody AvDevice device) {
        boolean success = deviceService.updateDevice(device);
        return ApiResponse.success(success);
    }

    @DeleteMapping("/{id}")
    @Operation(summary = "删除设备")
    public ApiResponse<Boolean> deleteDevice(
        @Parameter(description = "设备ID", required = true) @PathVariable Long id) {
        boolean success = deviceService.deleteDevice(id);
        return ApiResponse.success(success);
    }

    @PostMapping("/import")
    @Operation(summary = "批量导入设备")
    public ApiResponse<Map<String, Object>> importDevices(
        @Parameter(description = "Excel文件", required = true) @RequestParam("file") MultipartFile file) {
        Map<String, Object> result = deviceService.importDevices(file);
        return ApiResponse.success(result);
    }

    @GetMapping("/status/{id}")
    @Operation(summary = "获取设备实时状态")
    public ApiResponse<Integer> getDeviceStatus(
        @Parameter(description = "设备ID", required = true) @PathVariable Long id) {
        int status = deviceService.getDeviceStatus(id);
        return ApiResponse.success(status);
    }

    @GetMapping("/byStation/{stationId}")
    @Operation(summary = "根据站点ID获取设备列表")
    public ApiResponse<List<AvDevice>> getDevicesByStationId(
        @Parameter(description = "站点ID", required = true) @PathVariable Long stationId) {
        List<AvDevice> devices = deviceService.getDevicesByStationId(stationId);
        return ApiResponse.success(devices);
    }
}
