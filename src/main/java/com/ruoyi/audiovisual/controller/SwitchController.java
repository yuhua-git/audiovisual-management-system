package com.ruoyi.audiovisual.controller;

import com.ruoyi.audiovisual.domain.AvSwitch;
import com.ruoyi.audiovisual.dto.ApiResponse;
import com.ruoyi.audiovisual.dto.PageResult;
import com.ruoyi.audiovisual.service.ISwitchService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

/**
 * 开关控制器
 */
@RestController
@RequestMapping("/api/switch")
@Tag(name = "开关管理接口")
public class SwitchController {

    @Autowired
    private ISwitchService switchService;

    @GetMapping("/list")
    @Operation(summary = "获取开关列表", description = "支持分页和条件查询")
    public ApiResponse<PageResult<AvSwitch>> getSwitchList(
            @Parameter(description = "页码") @RequestParam(defaultValue = "1") int pageNum,
            @Parameter(description = "每页条数") @RequestParam(defaultValue = "10") int pageSize,
            @Parameter(description = "设备ID") @RequestParam(required = false) Long deviceId,
            @Parameter(description = "开关名称") @RequestParam(required = false) String switchName,
            @Parameter(description = "开关状态") @RequestParam(required = false) Integer status) {
        PageResult<AvSwitch> pageResult = switchService.getSwitchList(pageNum, pageSize, deviceId, switchName, status);
        return ApiResponse.success(pageResult);
    }

    @GetMapping("/{id}")
    @Operation(summary = "获取开关详情")
    public ApiResponse<AvSwitch> getSwitchById(
            @Parameter(description = "开关ID", required = true) @PathVariable Long id) {
        AvSwitch avSwitch = switchService.getSwitchById(id);
        return ApiResponse.success(avSwitch);
    }

    @PostMapping
    @Operation(summary = "新增开关")
    public ApiResponse<Boolean> addSwitch(
            @Parameter(description = "开关信息", required = true) @RequestBody AvSwitch avSwitch) {
        boolean success = switchService.addSwitch(avSwitch);
        return ApiResponse.success(success);
    }

    @PutMapping
    @Operation(summary = "更新开关")
    public ApiResponse<Boolean> updateSwitch(
            @Parameter(description = "开关信息", required = true) @RequestBody AvSwitch avSwitch) {
        boolean success = switchService.updateSwitch(avSwitch);
        return ApiResponse.success(success);
    }

    @DeleteMapping("/{id}")
    @Operation(summary = "删除开关")
    public ApiResponse<Boolean> deleteSwitch(
            @Parameter(description = "开关ID", required = true) @PathVariable Long id) {
        boolean success = switchService.deleteSwitch(id);
        return ApiResponse.success(success);
    }

    @PostMapping("/control/single")
    @Operation(summary = "控制单个开关")
    public ApiResponse<Map<String, Object>> controlSingleSwitch(
            @Parameter(description = "开关ID", required = true) @RequestParam Long switchId,
            @Parameter(description = "状态(1:开启,0:关闭)", required = true) @RequestParam Integer status) {
        Map<String, Object> result = switchService.controlSwitch(switchId, status);
        return ApiResponse.success(result);
    }

    @PostMapping("/control/batch")
    @Operation(summary = "批量控制开关")
    public ApiResponse<Map<String, Object>> controlBatchSwitches(
            @Parameter(description = "开关ID列表", required = true) @RequestBody List<Long> switchIds,
            @Parameter(description = "状态(1:开启,0:关闭)", required = true) @RequestParam Integer status) {
        Map<String, Object> result = switchService.batchControlSwitches(switchIds, status);
        return ApiResponse.success(result);
    }

    @GetMapping("/status/{id}")
    @Operation(summary = "获取开关实时状态")
    public ApiResponse<Integer> getSwitchStatus(
            @Parameter(description = "开关ID", required = true) @PathVariable Long id) {
        int status = switchService.getSwitchStatus(id);
        return ApiResponse.success(status);
    }

    @GetMapping("/byDevice/{deviceId}")
    @Operation(summary = "根据设备ID获取开关列表")
    public ApiResponse<List<AvSwitch>> getSwitchesByDeviceId(
            @Parameter(description = "设备ID", required = true) @PathVariable Long deviceId) {
        List<AvSwitch> switches = switchService.getSwitchesByDeviceId(deviceId);
        return ApiResponse.success(switches);
    }
}
