#!mainFile "../../../main.opy"

#Only remove the following directive if the gamemode does not use tricks such as A+0, A*0, "am" == "**", etc which would otherwise be optimized out.
#!optimizeStrict
#!rulePrefix "Event/奥利维娅的礼物"

# Event: EventId.OLIVIA_GIFT
# 下线规范：若下线此事件，请在本文件内将相关 rule 标记为 @Disabled（并写明日期/原因），然后同步移除 eventCatalog 注册、EVENT_CATALOG_ORDER 顺序项与聚合 include。
#
# 彩蛋：激活时按 EVT_OLIVIA_GIFT_CHANCE 概率触发；命中后经永久属性公共层随机获得一项小奖励
# （心之钢 +2 层 / 移速 +2% / 治疗强度 +4% / 减伤 +1%，仍受公共上下限与可用性过滤），未命中无奖励。
# 仍是普通增益事件；eventMission 记一次触发闩锁（setPlayerEvent 分配时清零），结算后 requestPlayerEventEnd 收尾。

rule "[VishkarEvent]: 奥利维娅的礼物":
    @Event eachPlayer
    @Team 1
    @Condition all([eventPlayer.hasSpawned(), eventPlayer.isAlive(), eventPlayer.eventId == EventId.OLIVIA_GIFT, eventPlayer.eventMission == 0]) == true

    eventPlayer.eventMission = 1
    wait(getAverageServerLoad() * 0.00032)
    if eventPlayer.eventId != EventId.OLIVIA_GIFT:
        return
    if random.uniform(0, 100) < EVT_OLIVIA_GIFT_CHANCE:
        eventPlayer.attributeDelta = 1
        rollRandomPermanentAttribute()
        if eventPlayer.attributeIndex == -1:
            smallMessage(eventPlayer, STR_MSG_ATTR_NONE.format(iconString(Icon.WARNING)))
        else:
            eventPlayer.attributeDelta = ATTR_OLIVIA_DELTA(eventPlayer.attributeIndex, 1)
            applyPermanentAttributeDelta()
            smallMessage(eventPlayer, STR_MSG_OLIVIA_GIFT_GAIN.format(iconString(Icon.CHECKMARK)))
            reportPermanentAttributeChange()
    else:
        smallMessage(eventPlayer, STR_MSG_OLIVIA_GIFT_EMPTY.format(iconString(Icon.DIAMOND)))
    requestPlayerEventEnd()
