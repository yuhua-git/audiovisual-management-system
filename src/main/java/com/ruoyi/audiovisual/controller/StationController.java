package com.ruoyi.audiovisual.controller;

import com.ruoyi.audiovisual.domain.AvStation;
import com.ruoyi.audiovisual.dto.ApiResponse;
import com.ruoyi.audiovisual.dto.PageResult;
import com.ruoyi.audiovisual.service.IStationService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;
import java.util.Map;

/**
 * 站点控制器
 */
@RestController
@RequestMapping("/api/station")
@Tag(name = "站点管理接口")
public class StationController {

    @Autowired
    private IStationService stationService;

    @GetMapping("/list")
    @Operation(summary = "获取站点列表", description = "支持分页和条件查询")
    public ApiResponse<PageResult<AvStation>> getStationList(
            @Parameter(description = "页码") @RequestParam(defaultValue = "1") int pageNum,
            @Parameter(description = "每页条数") @RequestParam(defaultValue = "10") int pageSize,
            @Parameter(description = "线路ID") @RequestParam(required = false) Long lineId,
            @Parameter(description = "站点名称") @RequestParam(required = false) String stationName) {
        PageResult<AvStation> pageResult = stationService.getStationList(pageNum, pageSize, lineId, stationName);
        return ApiResponse.success(pageResult);
    }

    @GetMapping("/{id}")
    @Operation(summary = "获取站点详情")
    public ApiResponse<AvStation> getStationById(
            @Parameter(description = "站点ID", required = true) @PathVariable Long id) {
        AvStation station = stationService.getStationById(id);
        return ApiResponse.success(station);
    }

    @PostMapping
    @Operation(summary = "新增站点")
    public ApiResponse<Boolean> addStation(
            @Parameter(description = "站点信息", required = true) @RequestBody AvStation station) {
        boolean success = stationService.addStation(station);
        return ApiResponse.success(success);
    }

    @PutMapping
    @Operation(summary = "更新站点")
    public ApiResponse<Boolean> updateStation(
            @Parameter(description = "站点信息", required = true) @RequestBody AvStation station) {
        boolean success = stationService.updateStation(station);
        return ApiResponse.success(success);
    }

    @DeleteMapping("/{id}")
    @Operation(summary = "删除站点")
    public ApiResponse<Boolean> deleteStation(
            @Parameter(description = "站点ID", required = true) @PathVariable Long id) {
        boolean success = stationService.deleteStation(id);
        return ApiResponse.success(success);
    }

    @PostMapping("/import")
    @Operation(summary = "批量导入站点")
    public ApiResponse<Map<String, Object>> importStations(
            @Parameter(description = "Excel文件", required = true) @RequestParam("file") MultipartFile file) {
        Map<String, Object> result = stationService.importStations(file);
        return ApiResponse.success(result);
    }

    @GetMapping("/all")
    @Operation(summary = "获取所有站点（不分页）")
    public ApiResponse<List<AvStation>> getAllStations() {
        List<AvStation> stations = stationService.getAllStations();
        return ApiResponse.success(stations);
    }
}
