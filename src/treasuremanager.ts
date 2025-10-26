import { log } from '@graphprotocol/graph-ts'
import {
  DepositToken as NewDepositToken,
  WithdrawToken as NewWithdrawToken,
  GrantRewardTokenAmount as NewGrantRewardTokenAmount,
  WithdrawManagerUpdate as NewWithdrawManagerUpdate,
} from '../generated/TreasureManager/TreasureManager'
import {
  DepositToken,
  WithdrawToken,
  GrantRewardTokenAmount,
  WithdrawManagerUpdate,
} from '../generated/schema'

// 处理代币存款事件
export function handleDepositToken(event: NewDepositToken): void {
  log.info('start handleDepositToken', [])
  // 使用发送者地址的十六进制字符串作为唯一 ID
  let eventId = event.params.sender.toHex()
  let depositToken = new DepositToken(eventId)

  depositToken.tokenAddress = event.params.tokenAddress
  depositToken.sender = event.params.sender
  depositToken.amount = event.params.amount
  depositToken.save()
  log.info('end handleDepositToken', [])
}

// 处理代币提取事件
export function handleWithdrawToken(event: NewWithdrawToken): void {
  log.info('start handleWithdrawToken', [])
  let eventId = event.params.withdrawAddress.toHex()
  let withdrawToken = new WithdrawToken(eventId)
  withdrawToken.tokenAddress = event.params.tokenAddress
  withdrawToken.withdrawAddress = event.params.withdrawAddress
  withdrawToken.amount = event.params.amount
  withdrawToken.save()
  log.info('end handleWithdrawToken', [])
}

// 处理奖励代币发放事件
export function handleGrantRewardTokenAmount(
  event: NewGrantRewardTokenAmount
): void {
  log.info('start handleGrantRewardTokenAmount', [])
  let eventId = event.params.granter.toHex()
  let grantRewardsEvent = new GrantRewardTokenAmount(eventId)
  grantRewardsEvent.amount = event.params.amount
  grantRewardsEvent.tokenAddress = event.params.tokenAddress
  grantRewardsEvent.granter = event.params.granter
  grantRewardsEvent.save()
  log.info('end handleGrantRewardTokenAmount', [])
}

// 处理提取管理器更新事件
export function handleWithdrawManagerUpdate(
  event: NewWithdrawManagerUpdate
): void {
  log.info('start handleWithdrawManagerUpdate', [])
  let eventId = event.params.withdrawManager.toHex()
  let withdrawManagerUpdate = new WithdrawManagerUpdate(eventId)
  withdrawManagerUpdate.withdrawManager = event.params.withdrawManager
  withdrawManagerUpdate.save()
  log.info('end handleWithdrawManagerUpdate', [])
}
