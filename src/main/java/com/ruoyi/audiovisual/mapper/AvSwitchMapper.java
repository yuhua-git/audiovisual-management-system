package com.ruoyi.audiovisual.mapper;

import com.ruoyi.audiovisual.domain.AvSwitch;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 开关数据访问层
 */
@Mapper
public interface AvSwitchMapper {

    /**
     * 查询开关列表（分页）
     */
    List<AvSwitch> selectSwitchList(@Param("start") int start, 
                                   @Param("pageSize") int pageSize, 
                                   @Param("deviceId") Long deviceId, 
                                   @Param("switchName") String switchName, 
                                   @Param("status") Integer status);

    /**
     * 查询开关总数
     */
    long countSwitch(@Param("deviceId") Long deviceId, 
                     @Param("switchName") String switchName, 
                     @Param("status") Integer status);

    /**
     * 根据ID查询开关
     */
    AvSwitch selectSwitchById(Long id);

    /**
     * 新增开关
     */
    int insertSwitch(AvSwitch avSwitch);

    /**
     * 更新开关
     */
    int updateSwitch(AvSwitch avSwitch);

    /**
     * 删除开关
     */
    int deleteSwitchById(Long id);

    /**
     * 根据设备ID查询开关列表
     */
    List<AvSwitch> selectSwitchesByDeviceId(Long deviceId);

    /**
     * 更新开关状态
     */
    int updateSwitchStatus(@Param("id") Long id, @Param("status") Integer status);

    /**
     * 批量更新开关状态
     */
    int batchUpdateSwitchStatus(@Param("ids") List<Long> ids, @Param("status") Integer status);

    /**
     * 检查开关名称是否存在
     */
    int checkSwitchNameExists(@Param("switchName") String switchName, 
                              @Param("deviceId") Long deviceId, 
                              @Param("excludeId") Long excludeId);
}