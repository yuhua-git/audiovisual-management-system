package com.ruoyi.audiovisual.mapper;

import com.ruoyi.audiovisual.domain.AvDevice;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 设备数据访问接口
 */
@Mapper
public interface AvDeviceMapper {

    /**
     * 分页查询设备列表
     */
    List<AvDevice> selectDeviceList(
            @Param("start") int start,
            @Param("pageSize") int pageSize,
            @Param("stationId") Long stationId,
            @Param("deviceName") String deviceName,
            @Param("status") Integer status);

    /**
     * 查询设备总数
     */
    long countDevice(
            @Param("stationId") Long stationId,
            @Param("deviceName") String deviceName,
            @Param("status") Integer status);

    /**
     * 根据ID查询设备
     */
    AvDevice selectDeviceById(@Param("id") Long id);

    /**
     * 根据设备编码查询设备
     */
    AvDevice selectByDeviceCode(@Param("deviceCode") String deviceCode);

    /**
     * 新增设备
     */
    int insertDevice(AvDevice device);

    /**
     * 更新设备
     */
    int updateDevice(AvDevice device);

    /**
     * 更新设备状态
     */
    int updateDeviceStatus(@Param("id") Long id, @Param("status") int status);

    /**
     * 删除设备
     */
    int deleteDevice(@Param("id") Long id);

    /**
     * 根据站点ID查询设备
     */
    List<AvDevice> selectDevicesByStationId(@Param("stationId") Long stationId);

    /**
     * 查询所有设备
     */
    List<AvDevice> selectAllDevices();

    /**
     * 查询设备关联的开关数量
     */
    int countRelatedSwitches(@Param("deviceId") Long deviceId);
}
