#!mainFile "../../main.opy"

#Only remove the following directive if the gamemode does not use tricks such as A+0, A*0, "am" == "**", etc which would otherwise be optimized out.
#!optimizeStrict

# 自选事件：空闲（无事件、无候选、无待选）满 EVT_PICK_COOLDOWN_MIN..MAX 秒后授予 1 次选择机会；
# 已有候选未确认时不再计时，选择机会最多 1 次、不叠加。
# 到期后按统一候选池发 EVT_PICK_OFFER_COUNT 张候选，确认结果写入承诺槽 eventNextIndex，
# 由 assignPlayerEvent 消费——系统不再自行掷骰分配事件。
# 候选沿用统一候选池（兼容池、权重、硬资格、Unique 唯一性、近期去重），不另设资格规则；
# 强制类型契约把候选限定在声明类型内（见 buildEventOffer）。
# 交互与 HUD 参照 PvZ 费斯卡科技选牌：候选卡片放在视线上，按住互动键再按选项键确认。

# 三张卡片在同一视线距离上横排，跟 pvz 选牌一致：横向 1.7 / 纵向 0.4 与 -0.15 的偏移量固定。
#!define EVENT_PICK_CARD_POSITION(x, y) (localPlayer.getEyePosition() + 30 * ((x) * worldVector(Vector.LEFT, localPlayer, Transform.ROTATION) + (y) * directionFromAngles(localPlayer.getHorizontalFacingAngle(), localPlayer.getVerticalFacingAngle() - 90) + 3 * localPlayer.getFacingDirection()))
#!define EVENT_PICK_CARD_KEY(i) (inputBindingString(Button.PRIMARY_FIRE) if (i) == 0 else inputBindingString(Button.SECONDARY_FIRE) if (i) == 1 else inputBindingString(Button.RELOAD))
#!define EVENT_PICK_CARD_HELD(i) ((localPlayer.isHoldingButton(Button.PRIMARY_FIRE) if (i) == 0 else localPlayer.isHoldingButton(Button.SECONDARY_FIRE) if (i) == 1 else localPlayer.isHoldingButton(Button.RELOAD)) and localPlayer.isHoldingButton(Button.INTERACT))
#!define EVENT_PICK_CARD_NAME(i) (("▶ 【{0}】 ◀".format(eventName[localPlayer.eventOffer[i]]) if EVENT_PICK_CARD_HELD(i) else "【{0}】".format(eventName[localPlayer.eventOffer[i]])) if len(localPlayer.eventOffer) > (i) else "")
#!define EVENT_PICK_CARD_DESC(i) ("{0} · {1}".format(EVENT_PICK_CARD_KEY(i), eventDesc[localPlayer.eventOffer[i]]) if len(localPlayer.eventOffer) > (i) else "")


rule "[VishkarEvent]: schedule event pick":
    @Event eachPlayer
    @Team 1
    @Condition getNumberOfPlayers(Team.2) == len(bastionPosition)
    @Condition all([vishkarEventActivated, eventPlayer.hasSpawned(), eventPlayer.eventId == -1, eventPlayer.eventNextIndex == -1, eventPlayer.eventPickPending == 0, len(eventPlayer.eventOffer) == 0]) == true
    @Condition eventPlayer.eventCompatibleBasePool != null
    @Condition PROFILE_EVENT_PLAYER_ELIGIBLE(eventPlayer)

    # 空闲即开始计时（开局或事件结束后）；期间出现事件或候选即中止，下一次空闲重新计时。
    wait(random.uniform(EVT_PICK_COOLDOWN_MIN, EVT_PICK_COOLDOWN_MAX), Wait.ABORT_WHEN_FALSE)
    eventPlayer.eventPickPending = 1


rule "[VishkarEvent]: build event offer":
    @Event eachPlayer
    @Team 1
    @Condition getNumberOfPlayers(Team.2) == len(bastionPosition)
    @Condition all([vishkarEventActivated, eventPlayer.hasSpawned(), eventPlayer.eventId == -1, eventPlayer.eventNextIndex == -1, eventPlayer.eventPickPending > 0, len(eventPlayer.eventOffer) == 0]) == true
    @Condition eventPlayer.eventCompatibleBasePool != null
    @Condition PROFILE_EVENT_PLAYER_ELIGIBLE(eventPlayer)

    # eventAssigning 覆盖整个生成过程：eventCandidateIndex / eventTempIndex 被本流程占用，
    # 其他流程不得在此期间读取或改写这批候选临时变量。
    eventPlayer.eventAssigning = true
    buildCandidatePool()
    # 强制类型契约把候选限定在声明类型内；该类型暂无候选时回落统一池，契约保留。
    if eventPlayer.eventForceType != -1:
        eventPlayer.eventCandidateIndex = eventPlayer.eventTempIndex.filter(lambda candidateIndex: eventCatalogType[candidateIndex] == eventPlayer.eventForceType)
        if len(eventPlayer.eventCandidateIndex) > 0:
            eventPlayer.eventTempIndex = eventPlayer.eventCandidateIndex
    while len(eventPlayer.eventOffer) < EVT_PICK_OFFER_COUNT and len(eventPlayer.eventTempIndex) > 0:
        wait(getAverageServerLoad() * 0.00032)
        rejecSampling()
        eventPlayer.eventOffer.append(eventPlayer.eventCandidateIndex)
        eventPlayer.eventTempIndex.remove(eventPlayer.eventCandidateIndex)
    # 窃贼标记只在其实际过滤了候选池的一次生成上消耗（与 setPlayerEvent 的候选池路径一致）
    if eventPlayer.thiefBuffStolen == true:
        eventPlayer.thiefBuffStolen = false
    eventPlayer.eventAssigning = false
    # 候选池为空时间隔重试：此时 eventOffer 仍为空，规则条件持续成立。
    wait(2)
    if ruleCondition:
        loop()


rule "[VishkarEvent]: confirm event pick":
    @Event eachPlayer
    @Team 1
    @Condition len(eventPlayer.eventOffer) > 0
    # 发牌期间候选逐张追加，此时不得确认，否则会与仍在进行的生成流程相互覆盖
    @Condition eventPlayer.eventAssigning == false
    @Condition eventPlayer.menu == 0
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition any([eventPlayer.isHoldingButton(Button.PRIMARY_FIRE), eventPlayer.isHoldingButton(Button.SECONDARY_FIRE), eventPlayer.isHoldingButton(Button.RELOAD)]) == true

    # 按住互动键再按选项键确认；长按判定期间任一条件不成立即放弃，避免误触直接确认。
    wait(EVT_PICK_CONFIRM_HOLD_TIME, Wait.ABORT_WHEN_FALSE)
    eventPlayer.eventPickIndex = 0 if eventPlayer.isHoldingButton(Button.PRIMARY_FIRE) else 1 if eventPlayer.isHoldingButton(Button.SECONDARY_FIRE) else 2
    if eventPlayer.eventPickIndex >= len(eventPlayer.eventOffer):
        return
    # 全队至多一名持有者的事件：生成时已排除被占用者，确认时必须按队友当前事件与已承诺事件再校验
    if eventPlayer.eventOffer[eventPlayer.eventPickIndex] in [EventId.PROPHET, EventId.SHARE_THE_PAIN] and len(getPlayers(Team.1).filter(lambda other: other != eventPlayer and (other.eventId == eventPlayer.eventOffer[eventPlayer.eventPickIndex] or other.eventNextIndex == eventPlayer.eventOffer[eventPlayer.eventPickIndex]))) > 0:
        smallMessage(eventPlayer, STR_MSG_EVENT_PICK_TAKEN.format(iconString(Icon.WARNING)))
        # 被队友先选走：丢弃本套候选，由生成规则按最新占用重发，选择次数保留。
        eventPlayer.eventOffer = []
        return
    eventPlayer.eventNextIndex = eventPlayer.eventOffer[eventPlayer.eventPickIndex]
    eventPlayer.eventOffer = []
    eventPlayer.eventPickPending--
    # 必须真正松开按键才能确认下一次，防止长按跨多次发牌连续确认。
    waitUntil(not eventPlayer.isHoldingButton(Button.INTERACT) or not any([eventPlayer.isHoldingButton(Button.PRIMARY_FIRE), eventPlayer.isHoldingButton(Button.SECONDARY_FIRE), eventPlayer.isHoldingButton(Button.RELOAD)]), 10)


# 死亡后不留半套候选：选择次数保留，重生后按最新局面重发。
rule "[VishkarEvent]: clear event offer on death":
    @Event playerDied
    @Team 1
    @Condition len(eventPlayer.eventOffer) > 0

    eventPlayer.eventOffer = []


# 顶部标题与按键提示 + 视线上的三张卡片（名字一行、按键与描述一行）。
# 只在有候选时显示；卡片颜色按当前按住的选项键高亮，与确认键一一对应。
rule "[VishkarEvent]: event pick offer HUD":
    hudSubheader(localPlayer if len(localPlayer.eventOffer) > 0 and localPlayer.menu == 0 else null, STR_HUD_EVENT_PICK_TITLE.format(localPlayer.eventPickPending), HudPosition.TOP, 3, Color.YELLOW, HudReeval.VISIBILITY_AND_STRING, SpecVisibility.NEVER)
    hudText(localPlayer if len(localPlayer.eventOffer) > 0 and localPlayer.menu == 0 else null, null, null, STR_HUD_EVENT_PICK_HINT.format(inputBindingString(Button.INTERACT), inputBindingString(Button.PRIMARY_FIRE), inputBindingString(Button.SECONDARY_FIRE), inputBindingString(Button.RELOAD)), HudPosition.TOP, 4, Color.WHITE, Color.WHITE, Color.WHITE, HudReeval.VISIBILITY_AND_STRING, SpecVisibility.NEVER)

    createInWorldText(localPlayer if len(localPlayer.eventOffer) > 0 and localPlayer.menu == 0 else null, EVENT_PICK_CARD_NAME(0), EVENT_PICK_CARD_POSITION(-1.7, 0.4), 2.2, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_STRING_AND_COLOR, Color.YELLOW if EVENT_PICK_CARD_HELD(0) else Color.WHITE, SpecVisibility.NEVER)
    createInWorldText(localPlayer if len(localPlayer.eventOffer) > 0 and localPlayer.menu == 0 else null, EVENT_PICK_CARD_DESC(0), EVENT_PICK_CARD_POSITION(-1.7, -0.15), 1.1, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_STRING_AND_COLOR, Color.YELLOW if EVENT_PICK_CARD_HELD(0) else Color.WHITE, SpecVisibility.NEVER)
    createInWorldText(localPlayer if len(localPlayer.eventOffer) > 0 and localPlayer.menu == 0 else null, EVENT_PICK_CARD_NAME(1), EVENT_PICK_CARD_POSITION(0, 0.4), 2.2, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_STRING_AND_COLOR, Color.YELLOW if EVENT_PICK_CARD_HELD(1) else Color.WHITE, SpecVisibility.NEVER)
    createInWorldText(localPlayer if len(localPlayer.eventOffer) > 0 and localPlayer.menu == 0 else null, EVENT_PICK_CARD_DESC(1), EVENT_PICK_CARD_POSITION(0, -0.15), 1.1, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_STRING_AND_COLOR, Color.YELLOW if EVENT_PICK_CARD_HELD(1) else Color.WHITE, SpecVisibility.NEVER)
    createInWorldText(localPlayer if len(localPlayer.eventOffer) > 0 and localPlayer.menu == 0 else null, EVENT_PICK_CARD_NAME(2), EVENT_PICK_CARD_POSITION(1.7, 0.4), 2.2, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_STRING_AND_COLOR, Color.YELLOW if EVENT_PICK_CARD_HELD(2) else Color.WHITE, SpecVisibility.NEVER)
    createInWorldText(localPlayer if len(localPlayer.eventOffer) > 0 and localPlayer.menu == 0 else null, EVENT_PICK_CARD_DESC(2), EVENT_PICK_CARD_POSITION(1.7, -0.15), 1.1, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_STRING_AND_COLOR, Color.YELLOW if EVENT_PICK_CARD_HELD(2) else Color.WHITE, SpecVisibility.NEVER)
