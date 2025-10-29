#!/bin/bash

# 停止本地 Graph Node 和 IPFS 网络
echo "🛑 停止本地 Graph Node 和 IPFS 网络..."

# 停止服务
docker-compose down

echo "✅ 服务已停止！"
echo ""
echo "💡 提示："
echo "  - 保留数据: docker-compose down"
echo "  - 清理数据: docker-compose down -v"


