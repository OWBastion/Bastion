#!mainFile "../../main.opy"

#Only remove the following directive if the gamemode does not use tricks such as A+0, A*0, "am" == "**", etc which would otherwise be optimized out.
#!optimizeStrict

subroutine setPlayerEvent
subroutine commitPlayerEventCategory

# 承诺槽模型：eventNextIndex 记录“已确定的下一个事件”，由玩家自选确认
# （events/allocation/eventPickOffer.opy）或编辑器/事件效果写入；下一次 setPlayerEvent
# 直接消费该承诺——预览与实发恒等。无承诺时（如编辑器自动事件）仍走统一候选池掷骰。
# 资格门槛只在掷骰当时判定；承诺一旦作出，即使门槛随后失效也不再重验——以这种可接受的
# 滞后换取“权威真实 next event”。混沌牌作为承诺值进入本流程：网关混沌牌在此兑现为真实结果
# 事件后再按普通事件启动，潘多拉的魔盒本身作为机制事件启动。
# eventNextIndex 必须跨 clearPlayerEvent 存活到下一次分配，因此不能在那里清零；
# 生命周期终点 = 消费、玩家重置、离开/重进。

def commitPlayerEventCategory():
    @Name "[VishkarEvent]: commit player event category"

    if eventPlayer.eventCategoryCommitted == true or eventPlayer.eventIsSelected == false:
        return
    if eventPlayer.eventType == EventType.BUFF:
        if eventPlayer.eventId != EventId.OLIVIA_GIFT:
            eventPlayer.eventCount[EventType.BUFF]++
    elif eventPlayer.eventType == EventType.DEBUFF:
        eventPlayer.eventCount[EventType.DEBUFF]++
    elif eventPlayer.eventType == EventType.MECH:
        eventPlayer.eventCount[EventType.MECH]++
    else:
        return
    eventPlayer.eventCategoryCommitted = true

def setPlayerEvent():
    @Name "[VishkarEvent]: set player event"

    # 已承诺的下一个事件（eventNextIndex，玩家自选确认/编辑器写入）优先于
    # 一切掷骰路径——预览与实发恒等；承诺在作出时已带全部门控。
    # eventAssigning 覆盖“分配开始 → 历史追加”：期间 eventLastId 尚未含本次事件，
    # 且 eventCandidateIndex / eventTempIndex 被本流程占用，其他生成流程不得并发改写。
    eventPlayer.eventAssigning = true
    eventPlayer.eventCandidateIndex = -1
    if eventPlayer.eventNextIndex != -1:
        eventPlayer.eventCandidateIndex = eventPlayer.eventNextIndex
        eventPlayer.eventNextIndex = -1
        eventPlayer.eventIsSelected = true
        # Unique 兜底：承诺有难同当在先，他人在此期间先一步持有/承诺。
        # 唯一性优先于承诺——作废承诺，改走候选池路径（唯一门控已剔除有难同当）。
        if eventPlayer.eventCandidateIndex == EventId.SHARE_THE_PAIN and len(getPlayers(Team.1).filter(lambda other: other != eventPlayer and (other.eventId == EventId.SHARE_THE_PAIN or other.eventNextIndex == EventId.SHARE_THE_PAIN))) > 0:
            eventPlayer.eventCandidateIndex = -1
        # 混沌网关牌：单层兑现为一个真实结果事件；结果事件照常走后续类别、时长、历史与播报。
        if eventPlayer.eventCandidateIndex in EVT_CHAOS_GATEWAY_EVENTS:
            wait(getAverageServerLoad() * 0.00032)
            resolveChaosGatewayEvent()
    if eventPlayer.eventCandidateIndex == -1:
        buildCandidatePool()
        wait(getAverageServerLoad() * 0.00032)
        rejecSampling()
    eventPlayer.eventCategoryCommitted = false
    eventPlayer.eventType = eventCatalogType[eventPlayer.eventCandidateIndex]
    eventPlayer.eventId = eventPlayer.eventCandidateIndex
    # 逐事件哨兵在分配时强制归零：上一事件的规则可能有越过 clearPlayerEvent 的迟到写入
    eventPlayer.eventMission = 0
    eventPlayer.eventMissionGoal = 0
    setEventDuration()
    commitPlayerEventCategory()
    wait(getAverageServerLoad() * 0.00032)
    if eventPlayer.eventLastId == null:
        eventPlayer.eventLastId = []
    eventPlayer.eventLastId.append(eventPlayer.eventCandidateIndex)
    if len(eventPlayer.eventLastId) > EVT_RECENT_EVENT_DEDUP_COUNT:
        eventPlayer.eventLastId = eventPlayer.eventLastId.slice(len(eventPlayer.eventLastId) - EVT_RECENT_EVENT_DEDUP_COUNT)
    eventPlayer.eventAssigning = false
    if eventPlayer.eventType == EventType.BUFF:
        playEffect(eventPlayer, DynamicEffect.ANA_BIOTIC_GRENADE_INCREASED_HEALING_SOUND, Color.WHITE, eventPlayer.getPosition(), 200)
    elif eventPlayer.eventType == EventType.DEBUFF:
        playEffect(eventPlayer, DynamicEffect.DEBUFF_IMPACT_SOUND, Color.WHITE, eventPlayer.getPosition(), 200)
    else:
        playEffect(eventPlayer, DynamicEffect.BUFF_EXPLOSION_SOUND, Color.WHITE, eventPlayer.getPosition(), 200)
    if eventDesc[eventPlayer.eventId] != null:
        smallMessage(
            eventPlayer,
            STR_MSG_EVENT_TRIGGER.format(
                abilityIconString(Hero.SOMBRA, Button.ULTIMATE),
                eventName[eventPlayer.eventId],
                STR_MSG_DURATION_SEC.format(eventDuration[eventPlayer.eventId]) if eventDuration[eventPlayer.eventId] > 0 else STR_MSG_DURATION_INSTANT
            )
        )
        smallMessage(
            eventPlayer,
            STR_MSG_EVENT_EFFECT.format(
                abilityIconString(Hero.SOMBRA, Button.ULTIMATE),
                eventDesc[eventPlayer.eventId].replace("\n", "，")
            )
        )
