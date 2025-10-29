# 本地 Graph Node 和 IPFS 网络设置

本指南将帮助您在本地启动 Graph Node 和 IPFS 网络，用于开发和测试 subgraph。

## 前置要求

- Docker 和 Docker Compose
- Node.js 和 pnpm

## 快速启动

### 1. 启动服务

```bash
# 使用脚本启动（推荐）
./start-local.sh

# 或手动启动
docker-compose up -d
```

### 2. 验证服务

```bash
# 检查服务状态
docker-compose ps

# 查看日志
docker-compose logs -f
```

## 服务端点

| 服务 | 端点 | 描述 |
|------|------|------|
| GraphQL HTTP | http://localhost:8000 | 主要的 GraphQL API |
| GraphQL WebSocket | ws://localhost:8001 | WebSocket 连接 |
| JSON-RPC Admin | http://localhost:8020 | 管理 API |
| Subgraph Status | http://localhost:8030 | 子图状态 API |
| Metrics | http://localhost:8040 | 指标监控 |
| IPFS API | http://localhost:5001 | IPFS API |
| IPFS Gateway | http://localhost:8080 | IPFS 网关 |
| PostgreSQL | localhost:5432 | 数据库 |

## 部署 Subgraph

### 1. 构建 subgraph

```bash
pnpm codegen
pnpm build
```

### 2. 创建 subgraph

```bash
graph create --node http://localhost:8020/ your-subgraph-name
```

### 3. 部署 subgraph

```bash
graph deploy --node http://localhost:8020/ --ipfs http://localhost:5001 your-subgraph-name
```

## 管理命令

```bash
# 启动服务
docker-compose up -d

# 停止服务
docker-compose down

# 重启服务
docker-compose restart

# 查看日志
docker-compose logs -f

# 清理所有数据
docker-compose down -v

# 进入容器
docker-compose exec graph-node bash
```

## 故障排除

### 1. 端口冲突

如果遇到端口冲突，请检查是否有其他服务占用了以下端口：
- 5432 (PostgreSQL)
- 5001, 8080, 4001 (IPFS)
- 8000, 8001, 8020, 8030, 8040 (Graph Node)

### 2. 数据持久化

数据存储在以下位置：
- PostgreSQL: `pgdata` Docker volume
- IPFS: `ipfsdata` Docker volume
- Graph Node: `./data` 目录

### 3. 重置环境

```bash
# 停止并清理所有数据
docker-compose down -v

# 删除本地数据目录
rm -rf ./data

# 重新启动
docker-compose up -d
```

## 网络配置

当前配置使用 Holesky 测试网络：
- RPC 端点: `https://eth-holesky.g.alchemy.com/v2/BvSZ5ZfdIwB-5SDXMz8PfGcbICYQqwrl`

如需使用其他网络，请修改 `docker-compose.yml` 中的 `ethereum` 环境变量。

## 监控和调试

### 查看服务健康状态

```bash
# 检查所有服务
docker-compose ps

# 检查特定服务日志
docker-compose logs graph-node
docker-compose logs ipfs
docker-compose logs postgres
```

### Graph Node 管理

访问 http://localhost:8020 查看 Graph Node 管理界面，您可以：
- 查看已部署的 subgraph
- 监控索引状态
- 管理数据源


