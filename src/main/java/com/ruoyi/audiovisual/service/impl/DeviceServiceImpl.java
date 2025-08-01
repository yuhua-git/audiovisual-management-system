package com.ruoyi.audiovisual.service.impl;

import com.ruoyi.audiovisual.domain.AvDevice;
import com.ruoyi.audiovisual.dto.PageResult;
import com.ruoyi.audiovisual.mapper.AvDeviceMapper;
import com.ruoyi.audiovisual.service.IDeviceService;
import com.ruoyi.audiovisual.component.DeviceConnectionPool;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.HashMap;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * 设备服务实现类
 */
@Service
public class DeviceServiceImpl implements IDeviceService {

    private static final Logger logger = LoggerFactory.getLogger(DeviceServiceImpl.class);

    private final AvDeviceMapper deviceMapper;
    private final DeviceConnectionPool connectionPool;

    public DeviceServiceImpl(AvDeviceMapper deviceMapper, DeviceConnectionPool connectionPool) {
        this.deviceMapper = deviceMapper;
        this.connectionPool = connectionPool;
    }

    @Override
    public PageResult<AvDevice> getDeviceList(int pageNum, int pageSize, Long stationId, String deviceName, Integer status) {
        // 计算分页起始位置
        int start = (pageNum - 1) * pageSize;
        
        // 查询数据
        List<AvDevice> list = deviceMapper.selectDeviceList(start, pageSize, stationId, deviceName, status);
        
        // 查询总记录数
        long total = deviceMapper.countDevice(stationId, deviceName, status);
        
        return new PageResult<>(total, pageNum, pageSize, list);
    }

    @Override
    public AvDevice getDeviceById(Long id) {
        return deviceMapper.selectDeviceById(id);
    }

    @Override
    @Transactional
    public boolean addDevice(AvDevice device) {
        // 检查设备编码是否已存在
        AvDevice exist = deviceMapper.selectByDeviceCode(device.getDeviceCode());
        if (exist != null) {
            throw new RuntimeException("设备编码已存在");
        }
        
        // 默认状态为离线
        if (device.getStatus() == null) {
            device.setStatus(0);
        }
        
        return deviceMapper.insertDevice(device) > 0;
    }

    @Override
    @Transactional
    public boolean updateDevice(AvDevice device) {
        // 检查设备编码是否已被其他设备使用
        AvDevice exist = deviceMapper.selectByDeviceCode(device.getDeviceCode());
        if (exist != null && !exist.getId().equals(device.getId())) {
            throw new RuntimeException("设备编码已存在");
        }
        
        return deviceMapper.updateDevice(device) > 0;
    }

    @Override
    @Transactional
    public boolean deleteDevice(Long id) {
        // 检查是否有关联的开关
        int switchCount = deviceMapper.countRelatedSwitches(id);
        if (switchCount > 0) {
            throw new RuntimeException("该设备关联了开关，无法删除");
        }
        
        return deviceMapper.deleteDevice(id) > 0;
    }

    @Override
    public Map<String, Object> importDevices(MultipartFile file) {
        // TODO: 实现Excel导入设备逻辑
        Map<String, Object> result = new HashMap<>();
        result.put("successCount", 0);
        result.put("failCount", 0);
        result.put("failList", new ArrayList<>());
        return result;
    }

    @Override
    public int getDeviceStatus(Long id) {
        // 先从数据库查询
        AvDevice device = getDeviceById(id);
        if (device == null) {
            throw new RuntimeException("设备不存在");
        }
        
        // 测试连接，更新状态
        boolean isConnected = testDeviceConnection(id);
        int status = isConnected ? 1 : 0;
        
        // 如果状态有变化，更新数据库
        if (device.getStatus() != status) {
            device.setStatus(status);
            deviceMapper.updateDeviceStatus(id, status);
        }
        
        return status;
    }

    @Override
    public List<AvDevice> getDevicesByStationId(Long stationId) {
        return deviceMapper.selectDevicesByStationId(stationId);
    }

    @Override
    public boolean testDeviceConnection(Long deviceId) {
        AvDevice device = getDeviceById(deviceId);
        if (device == null) {
            throw new RuntimeException("设备不存在");
        }
        
        try {
            // 使用连接池测试连接
            return connectionPool.testConnection(device);
        } catch (Exception e) {
            return false;
        }
    }

    @Override
    public void syncAllDeviceStatus() {
        // 获取所有设备
        List<AvDevice> devices = deviceMapper.selectAllDevices();
        
        // 逐个测试连接并更新状态
        for (AvDevice device : devices) {
            try {
                boolean isConnected = connectionPool.testConnection(device);
                int status = isConnected ? 1 : 0;
                
                if (device.getStatus() != status) {
                    deviceMapper.updateDeviceStatus(device.getId(), status);
                }
            } catch (Exception e) {
                // 记录日志，继续处理下一个设备
                logger.error("同步设备状态失败，设备ID: {}", device.getId(), e);
            }
        }
    }
}
