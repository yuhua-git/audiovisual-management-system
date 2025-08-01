package com.ruoyi.audiovisual.domain;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.io.Serializable;

/**
 * 站点实体类
 */
@Data
@Schema(description = "站点信息")
public class AvStation implements Serializable {
    private static final long serialVersionUID = 1L;

    @Schema(description = "站点ID", hidden = true)
    private Long id;

    @Schema(description = "站点名称", example = "总部大楼站点")
    private String stationName;

    @Schema(description = "站点编码", example = "ST001")
    private String stationCode;

    @Schema(description = "线路ID", example = "1")
    private Long lineId;

    @Schema(description = "线路名称", example = "主线路")
    private String lineName;

    @Schema(description = "站点描述", example = "位于总部大楼一层的音视频设备站点")
    private String description;
}
