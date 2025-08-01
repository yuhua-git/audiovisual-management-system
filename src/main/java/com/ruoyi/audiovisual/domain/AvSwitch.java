package com.ruoyi.audiovisual.domain;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.io.Serializable;

/**
 * 开关实体类
 */
@Data
@Schema(description = "开关信息")
public class AvSwitch implements Serializable {
    private static final long serialVersionUID = 1L;

    @Schema(description = "开关ID", hidden = true)
    private Long id;

    @Schema(description = "开关名称", example = "电源开关")
    private String switchName;

    @Schema(description = "设备ID", example = "1")
    private Long deviceId;

    @Schema(description = "设备名称", example = "会议室摄像头")
    private String deviceName;

    @Schema(description = "开关编码", example = "SW001")
    private String switchCode;

    @Schema(description = "开启指令", example = "ON")
    private String controlCmdOn;

    @Schema(description = "关闭指令", example = "OFF")
    private String controlCmdOff;

    @Schema(description = "开关状态", example = "0")
    private Integer status;

    @Schema(description = "开关描述", example = "控制摄像头电源的开关")
    private String description;
}
