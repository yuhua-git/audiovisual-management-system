#!/bin/bash

# API接口测试脚本
# 使用方法: ./test_api.sh

BASE_URL="http://localhost:8080/audiovisual"
COLOR_GREEN="\033[32m"
COLOR_RED="\033[31m"
COLOR_YELLOW="\033[33m"
COLOR_RESET="\033[0m"

echo "======================================"
echo "     音视频管理系统 API 测试"
echo "======================================"

# 测试函数
test_api() {
    local name="$1"
    local url="$2"
    local method="${3:-GET}"
    local data="$4"
    
    echo -e "\n${COLOR_YELLOW}测试: $name${COLOR_RESET}"
    echo "URL: $url"
    
    if [ "$method" = "GET" ]; then
        response=$(curl -s -w "\nHTTP_CODE:%{http_code}" "$url")
    else
        response=$(curl -s -w "\nHTTP_CODE:%{http_code}" -X "$method" -H "Content-Type: application/json" -d "$data" "$url")
    fi
    
    http_code=$(echo "$response" | grep "HTTP_CODE:" | cut -d: -f2)
    body=$(echo "$response" | sed '/HTTP_CODE:/d')
    
    if [ "$http_code" = "200" ]; then
        echo -e "${COLOR_GREEN}✓ 成功 (HTTP $http_code)${COLOR_RESET}"
        echo "响应: $(echo "$body" | head -c 200)..."
    else
        echo -e "${COLOR_RED}✗ 失败 (HTTP $http_code)${COLOR_RESET}"
        echo "响应: $body"
    fi
}

# 1. 基础健康检查
echo -e "\n${COLOR_YELLOW}=== 1. 基础功能测试 ===${COLOR_RESET}"
test_api "健康检查" "$BASE_URL/test/health"
test_api "数据库连接测试" "$BASE_URL/test/database"
test_api "服务状态检查" "$BASE_URL/test/services"
test_api "配置信息检查" "$BASE_URL/test/config"

# 2. API接口测试（如果配置生效）
echo -e "\n${COLOR_YELLOW}=== 2. API接口测试 ===${COLOR_RESET}"
test_api "站点列表" "$BASE_URL/api/station/list"
test_api "设备列表" "$BASE_URL/api/device/list"
test_api "开关列表" "$BASE_URL/api/switch/list"

# 3. 登录测试
echo -e "\n${COLOR_YELLOW}=== 3. 认证测试 ===${COLOR_RESET}"
test_api "用户登录" "$BASE_URL/api/auth/login" "POST" '{"username":"admin","password":"admin123"}'

# 4. 数据查询测试
echo -e "\n${COLOR_YELLOW}=== 4. 数据查询测试 ===${COLOR_RESET}"
test_api "站点搜索" "$BASE_URL/api/station/search?keyword=主控"
test_api "设备搜索" "$BASE_URL/api/device/search?keyword=摄像"
test_api "开关搜索" "$BASE_URL/api/switch/search?keyword=电源"

# 5. 状态检查
echo -e "\n${COLOR_YELLOW}=== 5. 状态检查测试 ===${COLOR_RESET}"
test_api "设备状态" "$BASE_URL/api/device/1/status"
test_api "开关状态" "$BASE_URL/api/switch/1/status"

echo -e "\n${COLOR_YELLOW}======================================${COLOR_RESET}"
echo -e "${COLOR_YELLOW}测试完成！${COLOR_RESET}"
echo -e "\n${COLOR_YELLOW}说明:${COLOR_RESET}"
echo "- 如果看到302错误，说明需要先登录或配置未生效"
echo "- 如果看到404错误，说明接口路径不存在"
echo "- 如果看到500错误，说明服务器内部错误"
echo "- 如果看到200成功，说明接口正常工作"
echo -e "\n${COLOR_YELLOW}建议:${COLOR_RESET}"
echo "1. 首先确保服务正在运行: lsof -i :8080"
echo "2. 如果测试控制器正常，说明基础功能OK"
echo "3. 如果API接口302，需要重启服务使配置生效"
echo "4. 查看详细测试指南: cat API_TEST_GUIDE.md"
echo "======================================"