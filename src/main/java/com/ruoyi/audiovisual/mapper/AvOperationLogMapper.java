package com.ruoyi.audiovisual.mapper;

import com.ruoyi.audiovisual.domain.AvOperationLog;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.Date;
import java.util.List;

/**
 * 操作日志数据访问层
 */
@Mapper
public interface AvOperationLogMapper {

    /**
     * 查询操作日志列表（分页）
     */
    List<AvOperationLog> selectOperationLogList(@Param("start") int start, 
                                               @Param("pageSize") int pageSize, 
                                               @Param("username") String username, 
                                               @Param("deviceId") Long deviceId, 
                                               @Param("startTime") Date startTime, 
                                               @Param("endTime") Date endTime);

    /**
     * 查询操作日志总数
     */
    long countOperationLog(@Param("username") String username, 
                          @Param("deviceId") Long deviceId, 
                          @Param("startTime") Date startTime, 
                          @Param("endTime") Date endTime);

    /**
     * 根据ID查询操作日志
     */
    AvOperationLog selectOperationLogById(Long id);

    /**
     * 新增操作日志
     */
    int insertOperationLog(AvOperationLog log);

    /**
     * 删除操作日志
     */
    int deleteOperationLogById(Long id);

    /**
     * 批量删除操作日志
     */
    int batchDeleteOperationLogs(@Param("ids") Long[] ids);

    /**
     * 根据时间删除过期日志
     */
    int deleteExpiredLogs(@Param("expiredDate") Date expiredDate);

    /**
     * 根据用户ID查询操作日志
     */
    List<AvOperationLog> selectOperationLogsByUserId(@Param("userId") Long userId, 
                                                    @Param("limit") Integer limit);

    /**
     * 根据设备ID查询操作日志
     */
    List<AvOperationLog> selectOperationLogsByDeviceId(@Param("deviceId") Long deviceId, 
                                                      @Param("limit") Integer limit);

    /**
     * 统计指定时间范围内的操作次数
     */
    int countOperationsByTimeRange(@Param("startTime") Date startTime, 
                                  @Param("endTime") Date endTime);
}