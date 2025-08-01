package com.ruoyi.audiovisual.domain;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;

/**
 * 操作日志实体类
 */
@Data
@Schema(description = "操作日志信息")
public class AvOperationLog implements Serializable {
    private static final long serialVersionUID = 1L;

    @Schema(description = "日志ID", hidden = true)
    private Long id;

    @Schema(description = "操作用户ID", example = "1")
    private Long userId;

    @Schema(description = "操作用户名", example = "admin")
    private String username;

    @Schema(description = "设备ID", example = "1")
    private Long deviceId;

    @Schema(description = "设备名称", example = "会议室摄像头")
    private String deviceName;

    @Schema(description = "开关ID", example = "1")
    private Long switchId;

    @Schema(description = "开关名称", example = "电源开关")
    private String switchName;

    @Schema(description = "操作类型", example = "1")
    private Integer operationType;

    @Schema(description = "操作内容", example = "开启电源开关")
    private String operationContent;

    @Schema(description = "操作结果", example = "1")
    private Integer result;

    @Schema(description = "失败原因", example = "设备离线")
    private String failReason;

    @Schema(description = "操作时间")
    private Date operateTime;

    @Schema(description = "操作IP", example = "192.168.1.10")
    private String operateIp;
}
