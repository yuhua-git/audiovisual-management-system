package com.ruoyi.audiovisual.controller;

import com.ruoyi.audiovisual.domain.AvOperationLog;
import com.ruoyi.audiovisual.dto.ApiResponse;
import com.ruoyi.audiovisual.dto.PageResult;
import com.ruoyi.audiovisual.service.ILogService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.Date;

/**
 * 日志控制器
 */
@RestController
@RequestMapping("/api/log")
@Tag(name = "日志管理接口")
public class LogController {

    @Autowired
    private ILogService logService;

    @GetMapping("/operation")
    @Operation(summary = "获取操作日志列表", description = "支持分页和条件查询")
    public ApiResponse<PageResult<AvOperationLog>> getOperationLogList(
            @Parameter(description = "页码") @RequestParam(defaultValue = "1") int pageNum,
            @Parameter(description = "每页条数") @RequestParam(defaultValue = "10") int pageSize,
            @Parameter(description = "操作用户名") @RequestParam(required = false) String username,
            @Parameter(description = "设备ID") @RequestParam(required = false) Long deviceId,
            @Parameter(description = "开始时间") @RequestParam(required = false) @DateTimeFormat(pattern = "yyyy-MM-dd HH:mm:ss") Date startTime,
            @Parameter(description = "结束时间") @RequestParam(required = false) @DateTimeFormat(pattern = "yyyy-MM-dd HH:mm:ss") Date endTime) {
        PageResult<AvOperationLog> pageResult = logService.getOperationLogList(
                pageNum, pageSize, username, deviceId, startTime, endTime);
        return ApiResponse.success(pageResult);
    }

    @GetMapping("/operation/{id}")
    @Operation(summary = "获取操作日志详情")
    public ApiResponse<AvOperationLog> getOperationLogById(
            @Parameter(description = "日志ID", required = true) @RequestParam Long id) {
        AvOperationLog log = logService.getOperationLogById(id);
        return ApiResponse.success(log);
    }
}
