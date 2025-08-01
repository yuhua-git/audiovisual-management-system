package com.ruoyi.audiovisual.config;

import org.apache.shiro.authc.*;
import org.apache.shiro.authz.AuthorizationInfo;
import org.apache.shiro.authz.SimpleAuthorizationInfo;
import org.apache.shiro.realm.AuthorizingRealm;
import org.apache.shiro.subject.PrincipalCollection;
/**
 * 自定义Realm，用于用户认证和授权
 */
public class CustomRealm extends AuthorizingRealm {

    /**
     * 授权方法，获取用户权限信息
     */
    @Override
    protected AuthorizationInfo doGetAuthorizationInfo(PrincipalCollection principals) {
        // 获取用户名
        String username = (String) principals.getPrimaryPrincipal();
        
        // TODO: 根据用户名查询用户权限信息
        SimpleAuthorizationInfo authorizationInfo = new SimpleAuthorizationInfo();
        
        // 示例：添加角色和权限
        // authorizationInfo.addRole("admin");
        // authorizationInfo.addStringPermission("device:view");
        
        return authorizationInfo;
    }

    /**
     * 认证方法，验证用户身份
     */
    @Override
    protected AuthenticationInfo doGetAuthenticationInfo(AuthenticationToken token) throws AuthenticationException {
        // 获取用户名和密码
        String username = (String) token.getPrincipal();
        String password = new String((char[]) token.getCredentials());
        
        // TODO: 根据用户名查询用户信息，验证密码
        // 这里应该从数据库查询用户信息进行验证
        
        // 示例：简单的用户验证逻辑
        if ("admin".equals(username) && "123456".equals(password)) {
            // 认证成功，返回认证信息
            return new SimpleAuthenticationInfo(username, password, getName());
        }
        
        // 认证失败，抛出异常
        throw new UnknownAccountException("用户名或密码错误");
    }

    /**
     * 清除缓存
     */
    public void clearCache() {
        clearCachedAuthorizationInfo(getAvailablePrincipal());
    }

    /**
     * 获取当前用户主体
     */
    private PrincipalCollection getAvailablePrincipal() {
        return org.apache.shiro.SecurityUtils.getSubject().getPrincipals();
    }
}