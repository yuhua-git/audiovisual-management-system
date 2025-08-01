package com.ruoyi.audiovisual.domain;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.io.Serializable;

/**
 * 设备实体类
 */
@Data
@Schema(description = "设备信息")
public class AvDevice implements Serializable {
    private static final long serialVersionUID = 1L;

    @Schema(description = "设备ID", hidden = true)
    private Long id;

    @Schema(description = "设备编码，编码唯一", required = true, example = "DEV001")
    private String deviceCode;

    @Schema(description = "设备名称", required = true, example = "会议室摄像头")
    private String deviceName;

    @Schema(description = "站点ID", required = true, example = "1")
    private Long stationId;

    @Schema(description = "站点名称", example = "总部大楼站点")
    private String stationName;

    @Schema(description = "设备IP地址", required = true, example = "192.168.1.100")
    private String ipAddress;

    @Schema(description = "端口号", required = true, example = "8080")
    private Integer port;

    @Schema(description = "设备类型：1-摄像头，2-音响，3-显示器", example = "1")
    private Integer deviceType;

    @Schema(description = "设备型号", example = "USR-TCP232-304")
    private String deviceModel;

    @Schema(description = "设备状态：0-离线，1-在线", example = "1")
    private Integer status;

    @Schema(description = "串口参数-波特率", example = "9600")
    private Integer baudRate;

    @Schema(description = "串口参数-数据位", example = "8")
    private Integer dataBits;

    @Schema(description = "串口参数-校验位：0-无，1-奇校验，2-偶校验", example = "0")
    private Integer parity;

    @Schema(description = "串口参数-停止位", example = "1")
    private Integer stopBits;

    @Schema(description = "设备描述", example = "用于会议室的高清摄像头")
    private String description;
}
