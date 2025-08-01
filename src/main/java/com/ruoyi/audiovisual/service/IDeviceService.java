package com.ruoyi.audiovisual.service;

import com.ruoyi.audiovisual.domain.AvDevice;
import com.ruoyi.audiovisual.dto.PageResult;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;
import java.util.Map;

/**
 * 设备服务接口
 */
public interface IDeviceService {

    /**
     * 获取设备列表（分页）
     */
    PageResult<AvDevice> getDeviceList(int pageNum, int pageSize, Long stationId, String deviceName, Integer status);

    /**
     * 根据ID获取设备
     */
    AvDevice getDeviceById(Long id);

    /**
     * 新增设备
     */
    boolean addDevice(AvDevice device);

    /**
     * 更新设备
     */
    boolean updateDevice(AvDevice device);

    /**
     * 删除设备
     */
    boolean deleteDevice(Long id);

    /**
     * 批量导入设备
     */
    Map<String, Object> importDevices(MultipartFile file);

    /**
     * 获取设备实时状态
     */
    int getDeviceStatus(Long id);

    /**
     * 根据站点ID获取设备列表
     */
    List<AvDevice> getDevicesByStationId(Long stationId);

    /**
     * 测试设备连接
     */
    boolean testDeviceConnection(Long deviceId);

    /**
     * 同步所有设备状态
     */
    void syncAllDeviceStatus();
}
