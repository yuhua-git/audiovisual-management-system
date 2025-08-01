package com.ruoyi.audiovisual.service;

import com.ruoyi.audiovisual.domain.AvStation;
import com.ruoyi.audiovisual.dto.PageResult;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;
import java.util.Map;

/**
 * 站点服务接口
 */
public interface IStationService {

    /**
     * 获取站点列表（分页）
     */
    PageResult<AvStation> getStationList(int pageNum, int pageSize, Long lineId, String stationName);

    /**
     * 根据ID获取站点
     */
    AvStation getStationById(Long id);

    /**
     * 新增站点
     */
    boolean addStation(AvStation station);

    /**
     * 更新站点
     */
    boolean updateStation(AvStation station);

    /**
     * 删除站点
     */
    boolean deleteStation(Long id);

    /**
     * 批量导入站点
     */
    Map<String, Object> importStations(MultipartFile file);

    /**
     * 获取所有站点（不分页）
     */
    List<AvStation> getAllStations();
}