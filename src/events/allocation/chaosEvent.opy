#!mainFile "../../main.opy"

#Only remove the following directive if the gamemode does not use tricks such as A+0, A*0, "am" == "**", etc which would otherwise be optimized out.
#!optimizeStrict

subroutine rollChaosOffer
subroutine resolveChaosGatewayEvent

# 混沌叠加（自选事件发牌期）：在普通分类候选之外，独立按 EVT_PICK_CHAOS_CHANCE 掷一次出现概率；
# 出现时本次发牌为 2 张同分类普通候选 + 1 张混沌牌（eventOfferChaos），至多一张。
# 只有掷出的分类原本有 >= EVT_PICK_OFFER_COUNT 个候选时才参与，保证 2 张普通候选可发完。
# 混沌牌先按各自同步权重（普通 1 / 质变 0.8 / 金色传说 0.6 / 潘多拉 0.8）在可用牌中加权抽一张；
# 潘多拉魔盒在永久属性净点数 <= 0 时不可重分，直接不入池，避免无效牌。
# 抽牌结果写入 eventPlayer.eventOfferChaos（-1 = 未出现）；不消耗候选池 eventTempIndex 中的普通事件。
def rollChaosOffer():
    @Name "[VishkarEvent]: roll chaos offer"

    eventPlayer.eventOfferChaos = -1
    if eventPlayer.eventCandidateIndex[eventPlayer.eventPickCategory] < EVT_PICK_OFFER_COUNT:
        return
    if random.uniform(0, 100) >= EVT_PICK_CHAOS_CHANCE:
        return

    # 候选池与 eventTempIndex 留给普通分类候选；只用发牌流程自身的 eventLoopCount / eventCandidateIndex[3] 暂存。
    eventPlayer.eventLoopCount = eventCatalogWeight[EventId.CHAOS_COMMON] + eventCatalogWeight[EventId.CHAOS_RARE] + eventCatalogWeight[EventId.CHAOS_LEGENDARY]
    if PANDORA_ATTRIBUTE_POINTS(eventPlayer) > 0:
        eventPlayer.eventLoopCount += eventCatalogWeight[EventId.PANDORA_BOX]
    if eventPlayer.eventLoopCount <= 0:
        return
    eventPlayer.eventCandidateIndex[3] = random.uniform(0, eventPlayer.eventLoopCount)
    if eventPlayer.eventCandidateIndex[3] < eventCatalogWeight[EventId.CHAOS_COMMON]:
        eventPlayer.eventOfferChaos = EventId.CHAOS_COMMON
    elif eventPlayer.eventCandidateIndex[3] - eventCatalogWeight[EventId.CHAOS_COMMON] < eventCatalogWeight[EventId.CHAOS_RARE]:
        eventPlayer.eventOfferChaos = EventId.CHAOS_RARE
    elif eventPlayer.eventCandidateIndex[3] - eventCatalogWeight[EventId.CHAOS_COMMON] - eventCatalogWeight[EventId.CHAOS_RARE] < eventCatalogWeight[EventId.CHAOS_LEGENDARY]:
        eventPlayer.eventOfferChaos = EventId.CHAOS_LEGENDARY
    elif PANDORA_ATTRIBUTE_POINTS(eventPlayer) > 0:
        eventPlayer.eventOfferChaos = EventId.PANDORA_BOX
    else:
        eventPlayer.eventOfferChaos = EventId.CHAOS_COMMON

# 网关混沌牌（普通 / 质变 / 金色传说）兑现：从兼容已注册事件（含仅混沌可抽的团队恶作剧事件，排除混沌牌自身）
# 中按平台权重档位抽 1 个结果事件写回 eventCandidateIndex，由 setPlayerEvent 按普通事件完整启动。
# 档位：金色传说 = SSR（权重 <= 0.4）；质变 = SR（0.4 < 权重 <= 0.8）；普通 = 普通池 R+N（权重 > 0.8）。
# 目标档位为空时依次回退到相邻更低档位（金色传说 -> 稀有 -> 普通；质变 -> 普通），再为空则回退到全部可用事件并记录 Inspector 日志。
# 结果池每档都重新过硬资格与有难同当全队唯一门控；先在排除 eventLastId 近期事件后的子集中抽，子集为空才用全档位。
def resolveChaosGatewayEvent():
    @Name "[VishkarEvent]: resolve chaos gateway event"

    # attributeIndex 暂存本次兑现的混沌牌（用于揭晓提示），attribute* 在本流程内只作 scratch
    eventPlayer.attributeIndex = eventPlayer.eventCandidateIndex
    eventPlayer.eventTempIndex = eventPlayer.eventCompatibleBasePool.filter(lambda candidateIndex: eventCatalogWeight[candidateIndex] > 0 and candidateIndex not in EVT_CHAOS_CARD_EVENTS)
    wait(getAverageServerLoad() * 0.00032)
    filterEventHardEligible()
    # 有难同当全队唯一：他人已生效、已承诺（eventNextIndex）或正预取锁定（eventCandidateIndex）都算占位
    if len(getPlayers(Team.1).filter(lambda other: other != eventPlayer and (other.eventId == EventId.SHARE_THE_PAIN or other.eventNextIndex == EventId.SHARE_THE_PAIN or other.eventCandidateIndex == EventId.SHARE_THE_PAIN))) > 0:
        eventPlayer.eventTempIndex.remove(EventId.SHARE_THE_PAIN)

    if eventPlayer.attributeIndex == EventId.CHAOS_LEGENDARY:
        eventPlayer.eventCandidateIndex = eventPlayer.eventTempIndex.filter(lambda candidateIndex: eventCatalogWeight[candidateIndex] <= EVT_CHAOS_RARITY_SSR_MAX)
        if len(eventPlayer.eventCandidateIndex) > 0:
            eventPlayer.eventTempIndex = eventPlayer.eventCandidateIndex
        else:
            logToInspector("[混沌] {0} 目标传说池为空，回退到稀有池".format(eventName[eventPlayer.attributeIndex]))
            eventPlayer.eventCandidateIndex = eventPlayer.eventTempIndex.filter(lambda candidateIndex: eventCatalogWeight[candidateIndex] > EVT_CHAOS_RARITY_SSR_MAX and eventCatalogWeight[candidateIndex] <= EVT_CHAOS_RARITY_SR_MAX)
            if len(eventPlayer.eventCandidateIndex) > 0:
                eventPlayer.eventTempIndex = eventPlayer.eventCandidateIndex
            else:
                logToInspector("[混沌] {0} 稀有池为空，回退到普通池".format(eventName[eventPlayer.attributeIndex]))
                eventPlayer.eventCandidateIndex = eventPlayer.eventTempIndex.filter(lambda candidateIndex: eventCatalogWeight[candidateIndex] > EVT_CHAOS_RARITY_SR_MAX)
                if len(eventPlayer.eventCandidateIndex) > 0:
                    eventPlayer.eventTempIndex = eventPlayer.eventCandidateIndex
                else:
                    logToInspector("[混沌] {0} 普通池为空，回退到全部可用事件".format(eventName[eventPlayer.attributeIndex]))
    elif eventPlayer.attributeIndex == EventId.CHAOS_RARE:
        eventPlayer.eventCandidateIndex = eventPlayer.eventTempIndex.filter(lambda candidateIndex: eventCatalogWeight[candidateIndex] > EVT_CHAOS_RARITY_SSR_MAX and eventCatalogWeight[candidateIndex] <= EVT_CHAOS_RARITY_SR_MAX)
        if len(eventPlayer.eventCandidateIndex) > 0:
            eventPlayer.eventTempIndex = eventPlayer.eventCandidateIndex
        else:
            logToInspector("[混沌] {0} 目标稀有池为空，回退到普通池".format(eventName[eventPlayer.attributeIndex]))
            eventPlayer.eventCandidateIndex = eventPlayer.eventTempIndex.filter(lambda candidateIndex: eventCatalogWeight[candidateIndex] > EVT_CHAOS_RARITY_SR_MAX)
            if len(eventPlayer.eventCandidateIndex) > 0:
                eventPlayer.eventTempIndex = eventPlayer.eventCandidateIndex
            else:
                logToInspector("[混沌] {0} 普通池为空，回退到全部可用事件".format(eventName[eventPlayer.attributeIndex]))
    else:
        eventPlayer.eventCandidateIndex = eventPlayer.eventTempIndex.filter(lambda candidateIndex: eventCatalogWeight[candidateIndex] > EVT_CHAOS_RARITY_SR_MAX)
        if len(eventPlayer.eventCandidateIndex) > 0:
            eventPlayer.eventTempIndex = eventPlayer.eventCandidateIndex
        else:
            logToInspector("[混沌] {0} 目标普通池为空，回退到全部可用事件".format(eventName[eventPlayer.attributeIndex]))

    # 近期去重优先：过滤后仍非空才替换，否则保留当前档位全集
    if eventPlayer.eventLastId != null and len(eventPlayer.eventLastId) > 0:
        eventPlayer.eventCandidateIndex = eventPlayer.eventTempIndex.filter(lambda candidateIndex: candidateIndex not in eventPlayer.eventLastId)
        if len(eventPlayer.eventCandidateIndex) > 0:
            eventPlayer.eventTempIndex = eventPlayer.eventCandidateIndex
    # 兜底：极端情况下所有档位与硬资格都无可用事件时，退到全部非混沌牌兼容事件，保证 rejecSampling 有池可抽
    if len(eventPlayer.eventTempIndex) == 0:
        eventPlayer.eventTempIndex = eventPlayer.eventCompatibleBasePool.filter(lambda candidateIndex: candidateIndex not in EVT_CHAOS_CARD_EVENTS)
        logToInspector("[混沌] {0} 无可用结果事件，使用全部兼容事件".format(eventName[eventPlayer.attributeIndex]))
    rejecSampling()
    smallMessage(eventPlayer, STR_MSG_CHAOS_REVEAL.format(abilityIconString(Hero.SOMBRA, Button.ULTIMATE), eventName[eventPlayer.eventCandidateIndex]))
    # 成就 75「不能放弃质变的理由」：attributeIndex 为本次消耗的混沌牌，eventCandidateIndex 为兑现后的真实事件；
    # 仅「混沌：质变」随到增益/机制累加连续次数，随到减益清零。解锁判定见 player/achievement.opy。
    if eventPlayer.attributeIndex == EventId.CHAOS_RARE:
        if eventCatalogType[eventPlayer.eventCandidateIndex] == EventType.BUFF or eventCatalogType[eventPlayer.eventCandidateIndex] == EventType.MECH:
            eventPlayer.dlcTimeChallenge[0] += 1
        else:
            eventPlayer.dlcTimeChallenge[0] = 0
