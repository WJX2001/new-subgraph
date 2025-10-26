#!/bin/bash

# 启动本地 Graph Node 和 IPFS 网络
echo "🚀 启动本地 Graph Node 和 IPFS 网络..."

# 创建数据目录
mkdir -p ./data

# 启动服务
docker-compose up -d

# 等待服务启动
echo "⏳ 等待服务启动..."
sleep 10

# 检查服务状态
echo "📊 检查服务状态..."
docker-compose ps

echo ""
echo "✅ 服务已启动！"
echo ""
echo "📋 服务端点："
echo "  - GraphQL HTTP: http://localhost:8000"
echo "  - GraphQL WebSocket: ws://localhost:8001"
echo "  - JSON-RPC Admin: http://localhost:8020"
echo "  - Subgraph Status: http://localhost:8030"
echo "  - Metrics: http://localhost:8040"
echo "  - IPFS API: http://localhost:5001"
echo "  - IPFS Gateway: http://localhost:8080"
echo "  - PostgreSQL: localhost:5433 (避免端口冲突)"
echo ""
echo "🔧 管理命令："
echo "  - 查看日志: docker-compose logs -f"
echo "  - 停止服务: docker-compose down"
echo "  - 重启服务: docker-compose restart"
echo "  - 清理数据: docker-compose down -v"
