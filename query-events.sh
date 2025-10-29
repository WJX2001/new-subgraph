#!/bin/bash

# GraphQL 查询脚本
echo "=== 查询 TreasureManager 事件 ==="

# 等待服务启动
echo "等待服务启动..."
sleep 5

# 查询存款事件
echo "1. 查询存款事件..."
curl -s -X POST \
  -H "Content-Type: application/json" \
  -d '{"query": "{ depositTokens(first: 10, orderBy: id, orderDirection: desc) { id tokenAddress sender amount } }"}' \
  http://localhost:8000/subgraphs/name/treasure-manager | jq '.'

echo -e "\n2. 查询提取事件..."
curl -s -X POST \
  -H "Content-Type: application/json" \
  -d '{"query": "{ withdrawTokens(first: 10, orderBy: id, orderDirection: desc) { id tokenAddress withdrawAddress amount } }"}' \
  http://localhost:8000/subgraphs/name/treasure-manager | jq '.'

echo -e "\n3. 查询奖励发放事件..."
curl -s -X POST \
  -H "Content-Type: application/json" \
  -d '{"query": "{ grantRewardTokenAmounts(first: 10, orderBy: id, orderDirection: desc) { id tokenAddress granter amount } }"}' \
  http://localhost:8000/subgraphs/name/treasure-manager | jq '.'

echo -e "\n4. 查询提取管理器更新事件..."
curl -s -X POST \
  -H "Content-Type: application/json" \
  -d '{"query": "{ withdrawManagerUpdates(first: 10, orderBy: id, orderDirection: desc) { id withdrawManager } }"}' \
  http://localhost:8000/subgraphs/name/treasure-manager | jq '.'

echo -e "\n=== 查询完成 ==="
