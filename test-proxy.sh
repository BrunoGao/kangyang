#!/bin/bash

# 康养AI检测系统 - 代理功能测试脚本

echo "🧪 测试康养AI检测系统代理功能"
echo "=================================="

# 设置测试URL
BACKEND_URL="http://localhost:8080"
FRONTEND_URL="http://localhost:3000"

echo ""
echo "1️⃣ 测试管理后端代理健康检查..."
curl -s "${BACKEND_URL}/api/edge/proxy/health" | jq '.' 2>/dev/null || echo "❌ 代理健康检查失败"

echo ""
echo "2️⃣ 测试边缘控制器列表..."
curl -s "${BACKEND_URL}/api/edge/controllers" | jq '.' 2>/dev/null || echo "❌ 获取边缘控制器列表失败"

echo ""
echo "3️⃣ 测试边缘统计信息..."
curl -s "${BACKEND_URL}/api/edge/statistics" | jq '.' 2>/dev/null || echo "❌ 获取统计信息失败"

echo ""
echo "4️⃣ 测试视频测试代理..."
curl -s "${BACKEND_URL}/api/edge/proxy/video/test-falldown" | jq '.' 2>/dev/null || echo "⚠️ 视频测试代理可能需要边缘服务在线"

echo ""
echo "5️⃣ 检查前端访问..."
echo "请在浏览器中打开以下地址进行功能测试："
echo "📱 前端界面: ${FRONTEND_URL}/video-test"
echo "🔧 后端API: ${BACKEND_URL}/api/edge/proxy/health"

echo ""
echo "6️⃣ 检查Docker容器状态..."
echo "运行的容器："
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}" | grep -E "(kangyang|edge|management)" || echo "❌ 未找到相关容器"

echo ""
echo "✅ 测试脚本完成！"
echo ""
echo "📝 使用说明："
echo "- 外网用户现在可以通过 http://14.127.218.178:3000/video-test 正常访问"
echo "- 前端自动通过管理后端代理访问边缘AI服务"
echo "- 无需开放8084/8085端口给外网用户"
echo "- 统一的安全管理和访问控制"