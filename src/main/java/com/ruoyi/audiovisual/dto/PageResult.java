package com.ruoyi.audiovisual.dto;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.io.Serializable;
import java.util.List;

/**
 * 分页结果DTO
 */
@Data
@Schema(description = "分页查询结果")
public class PageResult<T> implements Serializable {
    private static final long serialVersionUID = 1L;

    @Schema(description = "总记录数", example = "100")
    private long total;

    @Schema(description = "当前页码", example = "1")
    private int pageNum;

    @Schema(description = "每页记录数", example = "10")
    private int pageSize;

    @Schema(description = "总页数", example = "10")
    private int totalPages;

    @Schema(description = "当前页数据列表")
    private List<T> list;

    public PageResult() {
    }

    public PageResult(long total, int pageNum, int pageSize, List<T> list) {
        this.total = total;
        this.pageNum = pageNum;
        this.pageSize = pageSize;
        this.list = list;
        this.totalPages = (int) Math.ceil((double) total / pageSize);
    }
}
