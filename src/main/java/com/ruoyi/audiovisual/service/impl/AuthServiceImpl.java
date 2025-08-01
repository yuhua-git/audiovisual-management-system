package com.ruoyi.audiovisual.service.impl;

import com.ruoyi.audiovisual.service.IAuthService;
import org.apache.shiro.SecurityUtils;
import org.apache.shiro.authc.UsernamePasswordToken;
import org.apache.shiro.subject.Subject;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;

/**
 * 认证服务实现类
 */
@Service
public class AuthServiceImpl implements IAuthService {

    @Override
    public Map<String, Object> login(String username, String password) {
        Map<String, Object> result = new HashMap<>();
        
        try {
            // 获取当前用户
            Subject subject = SecurityUtils.getSubject();
            
            // 创建用户名密码令牌
            UsernamePasswordToken token = new UsernamePasswordToken(username, password);
            
            // 执行登录
            subject.login(token);
            
            // 登录成功，返回用户信息
            result.put("success", true);
            result.put("message", "登录成功");
            result.put("username", username);
            result.put("token", subject.getSession().getId().toString());
            
        } catch (Exception e) {
            result.put("success", false);
            result.put("message", "用户名或密码错误");
        }
        
        return result;
    }

    @Override
    public Map<String, Object> ssoLogin(String token) {
        Map<String, Object> result = new HashMap<>();
        
        // TODO: 实现SSO登录逻辑
        // 1. 验证SSO令牌的有效性
        // 2. 从SSO系统获取用户信息
        // 3. 创建本地会话
        
        // 临时实现
        result.put("success", true);
        result.put("message", "SSO登录成功");
        result.put("username", "sso_user");
        result.put("token", token);
        
        return result;
    }

    @Override
    public boolean logout() {
        try {
            Subject subject = SecurityUtils.getSubject();
            if (subject.isAuthenticated()) {
                subject.logout();
            }
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    @Override
    public Map<String, Object> getCurrentUserInfo() {
        Map<String, Object> userInfo = new HashMap<>();
        
        Subject subject = SecurityUtils.getSubject();
        if (subject.isAuthenticated()) {
            // 获取当前登录用户信息
            String username = (String) subject.getPrincipal();
            
            userInfo.put("username", username);
            userInfo.put("authenticated", true);
            userInfo.put("sessionId", subject.getSession().getId().toString());
            
            // TODO: 从数据库获取更详细的用户信息
            userInfo.put("roles", new String[]{"admin"});
            userInfo.put("permissions", new String[]{"device:view", "device:edit"});
        } else {
            userInfo.put("authenticated", false);
            userInfo.put("message", "用户未登录");
        }
        
        return userInfo;
    }
}