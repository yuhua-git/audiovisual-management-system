package com.ruoyi.audiovisual.controller;

import com.ruoyi.audiovisual.dto.ApiResponse;
import com.ruoyi.audiovisual.service.IAuthService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

/**
 * 认证控制器
 */
@RestController
@RequestMapping("/api/auth")
@Tag(name = "认证接口")
public class AuthController {

    @Autowired
    private IAuthService authService;

    @PostMapping("/login")
    @Operation(summary = "本地登录", description = "使用用户名密码登录系统")
    public ApiResponse<Map<String, Object>> login(
            @Parameter(description = "用户名", required = true) @RequestParam String username,
            @Parameter(description = "密码", required = true) @RequestParam String password) {
        Map<String, Object> result = authService.login(username, password);
        return ApiResponse.success(result);
    }

    @GetMapping("/sso")
    @Operation(summary = "单点登录", description = "通过企业SSO系统登录")
    public ApiResponse<Map<String, Object>> ssoLogin(
            @Parameter(description = "SSO令牌", required = true) @RequestParam String token) {
        Map<String, Object> result = authService.ssoLogin(token);
        return ApiResponse.success(result);
    }

    @PostMapping("/logout")
    @Operation(summary = "退出登录")
    public ApiResponse<Boolean> logout() {
        boolean success = authService.logout();
        return ApiResponse.success(success);
    }

    @GetMapping("/currentUser")
    @Operation(summary = "获取当前登录用户信息")
    public ApiResponse<Map<String, Object>> getCurrentUser() {
        Map<String, Object> userInfo = authService.getCurrentUserInfo();
        return ApiResponse.success(userInfo);
    }
}
