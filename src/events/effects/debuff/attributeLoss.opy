#!mainFile "../../../main.opy"

#Only remove the following directive if the gamemode does not use tricks such as A+0, A*0, "am" == "**", etc which would otherwise be optimized out.
#!optimizeStrict
#!rulePrefix "Event/属性叠属性：减益"

# Event: EventId.ATTRIBUTE_LOSS
# 下线规范：若下线此事件，请在本文件内将相关 rule 标记为 @Disabled（并写明日期/原因），然后同步移除 eventCatalog 注册、EVENT_CATALOG_ORDER 顺序项与聚合 include。
#
# 普通减益事件，可重复出现（每次均可叠加）：激活时在仍可下降的永久属性中均匀随机一项，
# 经公共层结算 心之钢 -8 层 / 移速 -6% / 治疗强度 -15% / 减伤 -3%（向下限移动，不制造额外易伤）。
# eventMission 记一次触发闩锁（setPlayerEvent 分配时清零）；无可下降属性时给出简短提示后自然到期。

rule "[VishkarEvent]: 属性叠属性：减益":
    @Event eachPlayer
    @Team 1
    @Condition all([eventPlayer.hasSpawned(), eventPlayer.isAlive(), eventPlayer.eventId == EventId.ATTRIBUTE_LOSS, eventPlayer.eventMission == 0]) == true

    eventPlayer.eventMission = 1
    wait(getAverageServerLoad() * 0.00032)
    if eventPlayer.eventId != EventId.ATTRIBUTE_LOSS:
        return
    eventPlayer.attributeDelta = -1
    rollRandomPermanentAttribute()
    if eventPlayer.attributeIndex == -1:
        smallMessage(eventPlayer, STR_MSG_ATTR_NONE.format(iconString(Icon.WARNING)))
    else:
        eventPlayer.attributeDelta = ATTR_STEP_DELTA(eventPlayer.attributeIndex, -1)
        applyPermanentAttributeDelta()
        reportPermanentAttributeChange()
