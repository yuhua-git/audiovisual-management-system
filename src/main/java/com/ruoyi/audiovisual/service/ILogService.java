package com.ruoyi.audiovisual.service;

import com.ruoyi.audiovisual.domain.AvOperationLog;
import com.ruoyi.audiovisual.dto.PageResult;

import java.util.Date;

/**
 * 日志服务接口
 */
public interface ILogService {

    /**
     * 获取操作日志列表（分页）
     * @param pageNum 页码
     * @param pageSize 每页条数
     * @param username 操作用户名
     * @param deviceId 设备ID
     * @param startTime 开始时间
     * @param endTime 结束时间
     * @return 分页结果
     */
    PageResult<AvOperationLog> getOperationLogList(int pageNum, int pageSize, String username, Long deviceId, Date startTime, Date endTime);

    /**
     * 根据ID获取操作日志详情
     * @param id 日志ID
     * @return 操作日志信息
     */
    AvOperationLog getOperationLogById(Long id);

    /**
     * 记录操作日志
     * @param log 操作日志信息
     * @return 是否成功
     */
    boolean saveOperationLog(AvOperationLog log);

    /**
     * 删除操作日志
     * @param id 日志ID
     * @return 是否成功
     */
    boolean deleteOperationLog(Long id);

    /**
     * 批量删除操作日志
     * @param ids 日志ID列表
     * @return 是否成功
     */
    boolean batchDeleteOperationLogs(Long[] ids);

    /**
     * 清理过期日志
     * @param days 保留天数
     * @return 清理的记录数
     */
    int cleanExpiredLogs(int days);
}