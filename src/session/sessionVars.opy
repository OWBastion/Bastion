#Global variables


globalvar bastionPosition 0
globalvar resetPosition 2
globalvar creditsPosition 3
globalvar endPosition 4
globalvar heroList 5
globalvar missingHeroes 6
globalvar maxDeath 7
globalvar kills 9
globalvar bastionBotTargetPrefer 10
globalvar textIDs 16

globalvar devList 23
globalvar __currentMap___ 24

globalvar rebootTime 27
globalvar targetPlayer 28
globalvar targetPlayerIndex 29
globalvar thirdPersonPosition 30
globalvar debugMode 31
globalvar bastionBotSeconFire 34

globalvar controlCenterPosition 36
globalvar controlJumpPosition 37
globalvar controlRespawnPosition 38
globalvar controlRespawnAxis 39
globalvar controlRespawnAxisThreshold 40
globalvar turnSpeedMultiplier 55
globalvar berserkerTime 56
globalvar eventDuration 58
globalvar eventName 59
globalvar eventDesc 60
globalvar eventWeight 65
globalvar hashTag 69
globalvar gamblerHeartsteelJackpot 70
globalvar vishkarEventActivated 72
globalvar eventCatalogId 82
globalvar eventCatalogType
globalvar eventCatalogWeight
globalvar heroColor 90
globalvar breathPalette 91
globalvar springBoardPosition 100
globalvar portalPosition 101
globalvar phaseHero 103
globalvar __currentMapText___ 105
globalvar classicMapVariant 108
globalvar __currentMapClassicText___
globalvar devEventCategory
globalvar devEventIndex
globalvar challengeTitleIds
globalvar hashTagWeightVerifyState
globalvar masteryRunCode
globalvar runCodeWeightTotal
globalvar eventCatalogWeightTotal

#Player variables

playervar heroNumber 0
playervar progressionDeathCount 1
playervar skipCount 2
playervar isWinner 3
playervar dmgReduc 4
playervar anaSleepLimit 5
playervar temp 6
playervar attacker 7
playervar target 9
playervar aimPosition 10
playervar turnSpeed 11
playervar nearestTargetOutOfLoS 13
playervar dvaStart 14
playervar healID 15
playervar isInPosition 16
playervar rainbowOff 17
playervar runDeathCount 18
playervar joinTime 19
playervar menu 20
playervar menuTextID 21
playervar isDev 22
playervar third 24
playervar hasNano 25
playervar nanoEffect 26
playervar invincible 27
playervar invincibleEffect 28
playervar isAirWalkEnabled 29
playervar isPortalEnabled 30
playervar controlCenterIndex 31
playervar controlJumpIndex 32
playervar controlPlayerRespawnPosition 33
playervar winnerTime 42
playervar eventMission 58
playervar eventEffectPlayers 59
playervar eventId 60
playervar eventLastId 61
playervar eventType 62
playervar eventCount 66
playervar eventEffect 68
playervar eventDurationHud 69
playervar eventLoopCount 70
playervar eventIsSelected 71
playervar eventCandidateIndex 72
playervar eventTempIndex 74
playervar eventCompatibleBasePool
playervar progressTailPending
playervar eventCategoryCommitted
playervar mod_speed_event 76
playervar mod_speed_perma 77
playervar mod_heal_event 78
playervar heal_recv 79
playervar mod_dmg_taken 81
playervar mod_dmg_perma 82
playervar healthId 85
playervar hack_timer 86
playervar targetSilence 88
playervar hudTextId 89
playervar heart_steel 90
playervar sizeHealth 92
playervar empProMax 95
playervar setPlayerHP 96
playervar dlcTimeChallenge 97
playervar knockback 99
playervar phaseState 100
playervar hp_data 101
playervar eventSize 104
playervar eventTargetHP 105
playervar lastThreatTime 108
playervar hudText 109
playervar eventMissionGoal 110
# 事件持有的伤害/治疗修正 ID，以单元素数组存放（空数组 = 未持有；ID 0 与 null 相等）
playervar altFormActive 111
playervar playerOnceEventState
playervar menuHeroIndex
playervar mod_heal_perma
# 钢铁防线本局完成次数，永久护甲 = 次数 × EVT_2_REWARD_ARMOR
playervar bulwarkCount
playervar eventModificationId
playervar eventMatchCounters
playervar eventNextIndex
playervar eventAssigning
# 自选事件：待用选择次数 / 当前候选（EventId 数组，空 = 无候选）/ 确认瞬间暂存的候选下标 / 本次先掷出的分类（-1 = 未掷，0==null 故用 -1 哨兵）
playervar eventPickPending
playervar eventOffer
# 候选卡片描述（与 eventOffer 同序同生命周期；世界文本不支持自动换行，发牌时预排版为多行字符串）
playervar eventOfferDesc
# 卡片描述折行 scratch（仅 wrapPickCardDesc 扫描期间使用，按玩家隔离以兼容扫描中的让帧）
playervar eventPickWrapSource
playervar eventPickWrapOutput
playervar eventPickWrapLine
playervar eventPickWrapToken
playervar eventPickWrapIndex
playervar eventPickWrapLineWidth
playervar eventPickWrapChar
playervar eventPickWrapCharWidth
playervar eventPickIndex
playervar eventPickCategory
playervar eventEndTime

playervar savedDataIndex

# 通关结算卡显示截止时间（绝对时刻，null = 不显示）：通关置 now+20，玩家菜单"显示结算卡"重置为 now+20；持久 20s 窗口无法复用事件 scratch 槽
playervar settlementCardEnd

# 自选事件混沌叠加：本次发牌附带的混沌牌（-1 = 无）；与 eventOffer 同生命周期
playervar eventOfferChaos
# 永久属性公共层 scratch（属性叠属性/奥利维娅的礼物/潘多拉的魔盒/混沌抽牌共用；事件效果与发牌阶段不并发）
playervar attributeIndex
playervar attributeDelta
playervar attributeApplied
playervar attributeChoices
playervar attributeAllocation
playervar attributeBefore
playervar attributeRemaining
playervar attributeLoopCount
playervar attributeGainIndex
playervar attributeLossIndex
