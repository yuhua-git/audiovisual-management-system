package com.ruoyi.audiovisual.service;

import java.util.Map;

/**
 * 认证服务接口
 */
public interface IAuthService {

    /**
     * 用户登录
     * @param username 用户名
     * @param password 密码
     * @return 登录结果，包含token等信息
     */
    Map<String, Object> login(String username, String password);

    /**
     * 单点登录
     * @param token SSO令牌
     * @return 登录结果，包含用户信息等
     */
    Map<String, Object> ssoLogin(String token);

    /**
     * 用户退出登录
     * @return 退出是否成功
     */
    boolean logout();

    /**
     * 获取当前登录用户信息
     * @return 用户信息
     */
    Map<String, Object> getCurrentUserInfo();
}