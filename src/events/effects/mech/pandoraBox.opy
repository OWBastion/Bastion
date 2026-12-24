#!mainFile "../../../main.opy"

#Only remove the following directive if the gamemode does not use tricks such as A+0, A*0, "am" == "**", etc which would otherwise be optimized out.
#!optimizeStrict
#!rulePrefix "Event/潘多拉的魔盒"

# Event: EventId.PANDORA_BOX
# 下线规范：若下线此事件，请在本文件内将相关 rule 标记为 @Disabled（并写明日期/原因），然后同步移除 eventCatalog 注册、EVENT_CATALOG_ORDER 顺序项与聚合 include。
#
# 混沌牌之一，本身是真实注册的机制事件：激活时把当前永久属性按固定换算折算成点数并随机重分，
# 规则与边界（净点数 <= 0 / 超过容量均不改动）见 effects/permanentAttributes.opy::redistributePandoraAttributes。
# eventMission 记一次触发闩锁，结算后 requestPlayerEventEnd 收尾。

rule "[VishkarEvent]: 潘多拉的魔盒":
    @Event eachPlayer
    @Team 1
    @Condition all([eventPlayer.hasSpawned(), eventPlayer.isAlive(), eventPlayer.eventId == EventId.PANDORA_BOX, eventPlayer.eventMission == 0]) == true

    eventPlayer.eventMission = 1
    wait(getAverageServerLoad() * 0.00032)
    if eventPlayer.eventId != EventId.PANDORA_BOX:
        return
    redistributePandoraAttributes()
    requestPlayerEventEnd()
