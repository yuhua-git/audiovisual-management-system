package com.ruoyi.audiovisual.service;

import com.ruoyi.audiovisual.domain.AvSwitch;
import com.ruoyi.audiovisual.dto.PageResult;

import java.util.List;
import java.util.Map;

/**
 * 开关服务接口
 */
public interface ISwitchService {

    /**
     * 获取开关列表（分页）
     */
    PageResult<AvSwitch> getSwitchList(int pageNum, int pageSize, Long deviceId, String switchName, Integer status);

    /**
     * 根据ID获取开关
     */
    AvSwitch getSwitchById(Long id);

    /**
     * 新增开关
     */
    boolean addSwitch(AvSwitch avSwitch);

    /**
     * 更新开关
     */
    boolean updateSwitch(AvSwitch avSwitch);

    /**
     * 删除开关
     */
    boolean deleteSwitch(Long id);

    /**
     * 控制开关
     */
    Map<String, Object> controlSwitch(Long switchId, Integer status);

    /**
     * 批量控制开关
     */
    Map<String, Object> batchControlSwitches(List<Long> switchIds, Integer status);

    /**
     * 获取开关实时状态
     */
    int getSwitchStatus(Long id);

    /**
     * 根据设备ID获取开关列表
     */
    List<AvSwitch> getSwitchesByDeviceId(Long deviceId);
}