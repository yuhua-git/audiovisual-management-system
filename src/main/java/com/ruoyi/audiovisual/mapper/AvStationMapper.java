package com.ruoyi.audiovisual.mapper;

import com.ruoyi.audiovisual.domain.AvStation;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 站点数据访问层
 */
@Mapper
public interface AvStationMapper {

    /**
     * 查询站点列表（分页）
     */
    List<AvStation> selectStationList(@Param("start") int start, 
                                      @Param("pageSize") int pageSize, 
                                      @Param("lineId") Long lineId, 
                                      @Param("stationName") String stationName);

    /**
     * 查询站点总数
     */
    long countStation(@Param("lineId") Long lineId, 
                      @Param("stationName") String stationName);

    /**
     * 根据ID查询站点
     */
    AvStation selectStationById(Long id);

    /**
     * 新增站点
     */
    int insertStation(AvStation station);

    /**
     * 更新站点
     */
    int updateStation(AvStation station);

    /**
     * 删除站点
     */
    int deleteStationById(Long id);

    /**
     * 获取所有站点（不分页）
     */
    List<AvStation> selectAllStations();

    /**
     * 根据线路ID查询站点列表
     */
    List<AvStation> selectStationsByLineId(Long lineId);

    /**
     * 检查站点名称是否存在
     */
    int checkStationNameExists(@Param("stationName") String stationName, 
                               @Param("excludeId") Long excludeId);
}