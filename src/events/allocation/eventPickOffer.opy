#!mainFile "../../main.opy"

#Only remove the following directive if the gamemode does not use tricks such as A+0, A*0, "am" == "**", etc which would otherwise be optimized out.
#!optimizeStrict

subroutine wrapPickCardDesc
subroutine flushPickWrapWord

# 自选事件：上一事件结束（或首次满足资格）后等待 EVT_PICK_INTERVAL_MIN~MAX 秒获得一次选择机会
# （eventPickPending，至多 1 次，不累积；未消耗前不开始下一次计时）。
# 有空闲待选机会时先按 EVT_PICK_CATEGORY_WEIGHT_* 权重掷出分类，再在该分类内从统一候选池发
# EVT_PICK_OFFER_COUNT 张候选；确认结果写入承诺槽 eventNextIndex，由 assignPlayerEvent 消费。
# 候选沿用统一候选池（兼容池、权重、硬资格、Unique 唯一性、近期去重），不另设资格规则；
# 分类只过滤候选范围，普通候选排除混沌牌与仅混沌可抽的团队恶作剧事件。
# 混沌叠加：分类掷出后独立掷 EVT_PICK_CHAOS_CHANCE，命中时改为 2 张同分类普通候选 + 1 张混沌牌
# （eventOfferChaos，至多一张）；未命中维持 3 张同分类候选。混沌牌本身仍是候选数组里的一项，确认路径不变。
# 交互与 HUD 参照 PvZ 费斯卡科技选牌：候选卡片放在视线上，按住互动键再按选项键确认。

# 三张卡片在同一视线距离上横排，跟 pvz 选牌一致：横向 1.7 / 纵向 0.4 与 -0.15 的偏移量固定。
#!define EVENT_PICK_CARD_POSITION(x, y) (localPlayer.getEyePosition() + 30 * ((x) * worldVector(Vector.LEFT, localPlayer, Transform.ROTATION) + (y) * directionFromAngles(localPlayer.getHorizontalFacingAngle(), localPlayer.getVerticalFacingAngle() - 90) + 3 * localPlayer.getFacingDirection()))
# 三张卡片从左到右：换弹 / 左键（主要攻击）/ 右键（辅助攻击）
#!define EVENT_PICK_CARD_KEY(i) (inputBindingString(Button.RELOAD) if (i) == 0 else inputBindingString(Button.PRIMARY_FIRE) if (i) == 1 else inputBindingString(Button.SECONDARY_FIRE))
#!define EVENT_PICK_CARD_HELD(i) ((localPlayer.isHoldingButton(Button.RELOAD) if (i) == 0 else localPlayer.isHoldingButton(Button.PRIMARY_FIRE) if (i) == 1 else localPlayer.isHoldingButton(Button.SECONDARY_FIRE)) and localPlayer.isHoldingButton(Button.INTERACT))
#!define EVENT_PICK_CARD_NAME(i) (("▶ 【{0}】 ◀".format(eventName[localPlayer.eventOffer[i]]) if EVENT_PICK_CARD_HELD(i) else "【{0}】".format(eventName[localPlayer.eventOffer[i]])) if len(localPlayer.eventOffer) > (i) else "")
#!define EVENT_PICK_CARD_DESC(i) (localPlayer.eventOfferDesc[i] if len(localPlayer.eventOfferDesc) > (i) else "")
# 世界文本不自动换行，长描述会盖住相邻卡片；发牌时按窄字符宽度折行（半角 1、其余 2），
# 每行约 14 个汉字 / 28 个半角字符，英文数字词整体保留，避免单词从中间断开。
#!define EVENT_PICK_DESC_LINE_WIDTH 28
# 单张描述按事件文本长度设置有界扫描上限，保证折行循环有静态上界
#!define EVENT_PICK_DESC_MAX_CHARS 512
#!define EVENT_PICK_DESC_NARROW_CHARS " abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789%+-.:;,_()[]·×"
#!define EVENT_PICK_DESC_WORD_CHARS "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789%+-._"
#!define EVENT_PICK_DESC_CLOSING_PUNCT "，。；、：）》】！？,.;:!?)"
#!define EVENT_PICK_CATEGORY_LABEL(category) (STR_HUD_EVENT_PICK_CAT_BUFF if (category) == EventType.BUFF else STR_HUD_EVENT_PICK_CAT_DEBUFF if (category) == EventType.DEBUFF else STR_HUD_EVENT_PICK_CAT_MECH if (category) == EventType.MECH else "")
# 生成过程中任一状态变化（死亡/重置/进入事件/菜单或结算卡打开/分类被清）都中止本次发牌并清理现场。
#!define EVENT_PICK_BUILD_INVALID any([eventPlayer.isAlive() != true, eventPlayer.eventId != -1, eventPlayer.eventNextIndex != -1, eventPlayer.eventPickPending <= 0, eventPlayer.eventCompatibleBasePool == null, eventPlayer.menu != 0, eventPlayer.settlementCardEnd != null, eventPlayer.eventAssigning != true])


def flushPickWrapWord():
    @Name "[VishkarEvent]: flush pick wrap word"

    if len(eventPlayer.eventPickWrapToken) <= 0:
        return
    if eventPlayer.eventPickWrapLineWidth > 0 and eventPlayer.eventPickWrapLineWidth + len(eventPlayer.eventPickWrapToken) > EVENT_PICK_DESC_LINE_WIDTH:
        eventPlayer.eventPickWrapOutput = "{0}{1}\n".format(eventPlayer.eventPickWrapOutput, eventPlayer.eventPickWrapLine)
        eventPlayer.eventPickWrapLine = ""
        eventPlayer.eventPickWrapLineWidth = 0
    eventPlayer.eventPickWrapLine = "{0}{1}".format(eventPlayer.eventPickWrapLine, eventPlayer.eventPickWrapToken)
    # 词内字符都是半角窄字符，宽度等于字符数
    eventPlayer.eventPickWrapLineWidth += len(eventPlayer.eventPickWrapToken)
    eventPlayer.eventPickWrapToken = ""


# 把当前候选卡片（eventOffer 末项）的描述折成多行并写入 eventOfferDesc 同下标处。
# 扫描按每 32 字符让一次帧（按玩家隔离的 scratch），调用方在返回后复查 EVENT_PICK_BUILD_INVALID。
def wrapPickCardDesc():
    @Name "[VishkarEvent]: wrap pick card description"

    eventPlayer.eventPickWrapSource = eventDesc[eventPlayer.eventOffer[len(eventPlayer.eventOffer) - 1]]
    eventPlayer.eventPickWrapIndex = 0
    eventPlayer.eventPickWrapLine = ""
    eventPlayer.eventPickWrapLineWidth = 0
    eventPlayer.eventPickWrapToken = ""
    eventPlayer.eventPickWrapOutput = ""
    while eventPlayer.eventPickWrapIndex < EVENT_PICK_DESC_MAX_CHARS:
        if eventPlayer.eventPickWrapIndex >= len(eventPlayer.eventPickWrapSource):
            break
        if eventPlayer.eventPickWrapIndex % 32 == 0:
            wait(getAverageServerLoad() * 0.00032)
        eventPlayer.eventPickWrapChar = eventPlayer.eventPickWrapSource.substring(eventPlayer.eventPickWrapIndex, 1)
        eventPlayer.eventPickWrapCharWidth = 1 if strContains(EVENT_PICK_DESC_NARROW_CHARS, eventPlayer.eventPickWrapChar) else 2
        eventPlayer.eventPickWrapIndex += 1
        if eventPlayer.eventPickWrapChar == "\n":
            flushPickWrapWord()
            eventPlayer.eventPickWrapOutput = "{0}{1}\n".format(eventPlayer.eventPickWrapOutput, eventPlayer.eventPickWrapLine)
            eventPlayer.eventPickWrapLine = ""
            eventPlayer.eventPickWrapLineWidth = 0
        elif strContains(EVENT_PICK_DESC_WORD_CHARS, eventPlayer.eventPickWrapChar):
            eventPlayer.eventPickWrapToken = "{0}{1}".format(eventPlayer.eventPickWrapToken, eventPlayer.eventPickWrapChar)
        else:
            flushPickWrapWord()
            if eventPlayer.eventPickWrapChar == " ":
                if eventPlayer.eventPickWrapLineWidth + eventPlayer.eventPickWrapCharWidth > EVENT_PICK_DESC_LINE_WIDTH:
                    if eventPlayer.eventPickWrapLineWidth > 0:
                        eventPlayer.eventPickWrapOutput = "{0}{1}\n".format(eventPlayer.eventPickWrapOutput, eventPlayer.eventPickWrapLine)
                        eventPlayer.eventPickWrapLine = ""
                        eventPlayer.eventPickWrapLineWidth = 0
                elif eventPlayer.eventPickWrapLineWidth > 0:
                    eventPlayer.eventPickWrapLine = "{0}{1}".format(eventPlayer.eventPickWrapLine, eventPlayer.eventPickWrapChar)
                    eventPlayer.eventPickWrapLineWidth += eventPlayer.eventPickWrapCharWidth
            else:
                if eventPlayer.eventPickWrapLineWidth > 0 and eventPlayer.eventPickWrapLineWidth + eventPlayer.eventPickWrapCharWidth > EVENT_PICK_DESC_LINE_WIDTH and not strContains(EVENT_PICK_DESC_CLOSING_PUNCT, eventPlayer.eventPickWrapChar):
                    eventPlayer.eventPickWrapOutput = "{0}{1}\n".format(eventPlayer.eventPickWrapOutput, eventPlayer.eventPickWrapLine)
                    eventPlayer.eventPickWrapLine = ""
                    eventPlayer.eventPickWrapLineWidth = 0
                eventPlayer.eventPickWrapLine = "{0}{1}".format(eventPlayer.eventPickWrapLine, eventPlayer.eventPickWrapChar)
                eventPlayer.eventPickWrapLineWidth += eventPlayer.eventPickWrapCharWidth
    flushPickWrapWord()
    eventPlayer.eventPickWrapOutput = "{0}{1}".format(eventPlayer.eventPickWrapOutput, eventPlayer.eventPickWrapLine)
    eventPlayer.eventOfferDesc.append("{0}\n{1}".format(EVENT_PICK_CARD_KEY(len(eventPlayer.eventOffer) - 1), eventPlayer.eventPickWrapOutput))


# 抽取机会计时：只在无当前事件、无已承诺事件、无待选机会、无候选时运行；死亡不重置计时。
# 事件结束（或首次满足资格）后开始随机 45~60 秒计时；生成待选机会后条件转假并停止计时，
# 直到机会被确认消耗、下一个事件结束才重新开始下一轮，因此不会积攒多次机会。
rule "[VishkarEvent]: event pick timer":
    @Event eachPlayer
    @Team 1
    @Condition all([vishkarEventActivated, eventPlayer.hasSpawned(), PROFILE_EVENT_PLAYER_ELIGIBLE(eventPlayer), eventPlayer.eventId == -1, eventPlayer.eventNextIndex == -1, eventPlayer.eventPickPending == 0, len(eventPlayer.eventOffer) == 0, eventPlayer.eventPickCategory == -1, eventPlayer.eventAssigning == false]) == true

    wait(random.uniform(EVT_PICK_INTERVAL_MIN, EVT_PICK_INTERVAL_MAX), Wait.ABORT_WHEN_FALSE)
    eventPlayer.eventPickPending = 1


rule "[VishkarEvent]: build event offer":
    @Event eachPlayer
    @Team 1
    @Condition getNumberOfPlayers(Team.2) == len(bastionPosition)
    @Condition all([vishkarEventActivated, eventPlayer.hasSpawned(), eventPlayer.isAlive(), eventPlayer.menu == 0, eventPlayer.settlementCardEnd == null, eventPlayer.eventId == -1, eventPlayer.eventNextIndex == -1, eventPlayer.eventPickPending > 0, len(eventPlayer.eventOffer) == 0, eventPlayer.eventPickCategory == -1]) == true
    @Condition eventPlayer.eventCompatibleBasePool != null
    @Condition PROFILE_EVENT_PLAYER_ELIGIBLE(eventPlayer)

    # eventAssigning 覆盖整个生成过程：eventCandidateIndex / eventTempIndex 被本流程占用，
    # 其他流程不得在此期间读取或改写这批候选临时变量。
    eventPlayer.eventAssigning = true
    eventPlayer.eventPickCategory = -1
    buildCandidatePool()
    if EVENT_PICK_BUILD_INVALID:
        goto lbl_pick_build_abort
    # 统计分类候选数：[BUFF, DEBUFF, MECH]（与 EventType 枚举值同下标）。
    eventPlayer.eventCandidateIndex = [
        len(eventPlayer.eventTempIndex.filter(lambda candidateIndex: eventCatalogType[candidateIndex] == EventType.BUFF)),
        len(eventPlayer.eventTempIndex.filter(lambda candidateIndex: eventCatalogType[candidateIndex] == EventType.DEBUFF)),
        len(eventPlayer.eventTempIndex.filter(lambda candidateIndex: eventCatalogType[candidateIndex] == EventType.MECH))
    ]
    # 优先只从候选数 >= EVT_PICK_OFFER_COUNT 的分类中抽；都不足 3 时退化为任意非空分类（可能少于三张）。
    eventPlayer.eventPickIndex = EVT_PICK_OFFER_COUNT if any([eventPlayer.eventCandidateIndex[0] >= EVT_PICK_OFFER_COUNT, eventPlayer.eventCandidateIndex[1] >= EVT_PICK_OFFER_COUNT, eventPlayer.eventCandidateIndex[2] >= EVT_PICK_OFFER_COUNT]) else 1
    eventPlayer.eventLoopCount = (EVT_PICK_CATEGORY_WEIGHT_BUFF if eventPlayer.eventCandidateIndex[0] >= eventPlayer.eventPickIndex else 0) + (EVT_PICK_CATEGORY_WEIGHT_DEBUFF if eventPlayer.eventCandidateIndex[1] >= eventPlayer.eventPickIndex else 0) + (EVT_PICK_CATEGORY_WEIGHT_MECH if eventPlayer.eventCandidateIndex[2] >= eventPlayer.eventPickIndex else 0)
    # 总候选为空：不进入每 2 秒空转重掷；直接退出，等待条件边沿（英雄推进/事件结束/菜单关闭/复活等）再次触发。
    if eventPlayer.eventLoopCount <= 0:
        goto lbl_pick_build_abort
    # 按分类权重掷一次；eventCandidateIndex[3] 暂存掷点，跳过不满足门槛的分类。
    eventPlayer.eventCandidateIndex.append(random.uniform(0, eventPlayer.eventLoopCount))
    eventPlayer.eventPickCategory = -1
    if eventPlayer.eventCandidateIndex[0] >= eventPlayer.eventPickIndex:
        if eventPlayer.eventCandidateIndex[3] < EVT_PICK_CATEGORY_WEIGHT_BUFF:
            eventPlayer.eventPickCategory = EventType.BUFF
        else:
            eventPlayer.eventCandidateIndex[3] -= EVT_PICK_CATEGORY_WEIGHT_BUFF
    if eventPlayer.eventPickCategory == -1 and eventPlayer.eventCandidateIndex[1] >= eventPlayer.eventPickIndex:
        if eventPlayer.eventCandidateIndex[3] < EVT_PICK_CATEGORY_WEIGHT_DEBUFF:
            eventPlayer.eventPickCategory = EventType.DEBUFF
        else:
            eventPlayer.eventCandidateIndex[3] -= EVT_PICK_CATEGORY_WEIGHT_DEBUFF
    if eventPlayer.eventPickCategory == -1 and eventPlayer.eventCandidateIndex[2] >= eventPlayer.eventPickIndex:
        eventPlayer.eventPickCategory = EventType.MECH
    if eventPlayer.eventPickCategory == -1:
        if eventPlayer.eventCandidateIndex[0] >= eventPlayer.eventPickIndex:
            eventPlayer.eventPickCategory = EventType.BUFF
        elif eventPlayer.eventCandidateIndex[1] >= eventPlayer.eventPickIndex:
            eventPlayer.eventPickCategory = EventType.DEBUFF
        else:
            eventPlayer.eventPickCategory = EventType.MECH
    # 候选限定在掷出的分类内；剩余的加权拒绝采样只在该分类的候选里取，保证互不重复。
    eventPlayer.eventTempIndex = eventPlayer.eventTempIndex.filter(lambda candidateIndex: eventCatalogType[candidateIndex] == eventPlayer.eventPickCategory)
    # 混沌叠加：独立掷一次是否出现混沌牌；出现时少发 1 张普通候选，最后追加混沌牌（放在第 3 张，右键）。
    rollChaosOffer()
    eventPlayer.eventPickIndex = EVT_PICK_OFFER_COUNT - 1 if eventPlayer.eventOfferChaos != -1 else EVT_PICK_OFFER_COUNT
    while len(eventPlayer.eventOffer) < eventPlayer.eventPickIndex and len(eventPlayer.eventTempIndex) > 0:
        wait(getAverageServerLoad() * 0.00032)
        # 重置会清空 tempIndex 并把 eventAssigning 置 false；此时不得再调用随机抽取
        if eventPlayer.eventAssigning != true or len(eventPlayer.eventTempIndex) == 0:
            goto lbl_pick_build_abort
        rejecSampling()
        if EVENT_PICK_BUILD_INVALID:
            goto lbl_pick_build_abort
        eventPlayer.eventOffer.append(eventPlayer.eventCandidateIndex)
        wrapPickCardDesc()
        if EVENT_PICK_BUILD_INVALID:
            goto lbl_pick_build_abort
        eventPlayer.eventTempIndex.remove(eventPlayer.eventCandidateIndex)
    if eventPlayer.eventOfferChaos != -1 and len(eventPlayer.eventOffer) == EVT_PICK_OFFER_COUNT - 1:
        eventPlayer.eventOffer.append(eventPlayer.eventOfferChaos)
        wrapPickCardDesc()
        if EVENT_PICK_BUILD_INVALID:
            goto lbl_pick_build_abort
    eventPlayer.eventAssigning = false
    eventPlayer.eventCandidateIndex = -1
    eventPlayer.eventTempIndex = []
    eventPlayer.eventIsSelected = false
    return

    lbl_pick_build_abort:
    eventPlayer.eventOffer = []
    eventPlayer.eventOfferDesc = []
    eventPlayer.eventPickCategory = -1
    eventPlayer.eventOfferChaos = -1
    eventPlayer.eventAssigning = false
    eventPlayer.eventCandidateIndex = -1
    eventPlayer.eventTempIndex = []
    eventPlayer.eventIsSelected = false


rule "[VishkarEvent]: confirm event pick":
    @Event eachPlayer
    @Team 1
    @Condition len(eventPlayer.eventOffer) > 0
    # 发牌期间候选逐张追加，此时不得确认，否则会与仍在进行的生成流程相互覆盖
    @Condition eventPlayer.eventAssigning == false
    @Condition eventPlayer.isAlive()
    @Condition eventPlayer.settlementCardEnd == null
    @Condition eventPlayer.menu == 0
    @Condition eventPlayer.isHoldingButton(Button.INTERACT) == true
    @Condition any([eventPlayer.isHoldingButton(Button.PRIMARY_FIRE), eventPlayer.isHoldingButton(Button.SECONDARY_FIRE), eventPlayer.isHoldingButton(Button.RELOAD)]) == true

    # 按住互动键再按选项键确认；长按判定期间任一条件不成立即放弃，避免误触直接确认。
    wait(EVT_PICK_CONFIRM_HOLD_TIME, Wait.ABORT_WHEN_FALSE)
    eventPlayer.eventPickIndex = 1 if eventPlayer.isHoldingButton(Button.PRIMARY_FIRE) else 2 if eventPlayer.isHoldingButton(Button.SECONDARY_FIRE) else 0
    if eventPlayer.eventPickIndex >= len(eventPlayer.eventOffer):
        return
    # 全队至多一名持有者的事件：生成时已排除被占用者，确认时必须按队友当前事件与已承诺事件再校验
    if eventPlayer.eventOffer[eventPlayer.eventPickIndex] == EventId.SHARE_THE_PAIN and len(getPlayers(Team.1).filter(lambda other: other != eventPlayer and (other.eventId == eventPlayer.eventOffer[eventPlayer.eventPickIndex] or other.eventNextIndex == eventPlayer.eventOffer[eventPlayer.eventPickIndex]))) > 0:
        smallMessage(eventPlayer, STR_MSG_EVENT_PICK_TAKEN.format(iconString(Icon.WARNING)))
        # 被队友先选走：丢弃本套候选与已掷分类，由生成规则按最新占用重发，选择次数保留。
        eventPlayer.eventOffer = []
        eventPlayer.eventOfferDesc = []
        eventPlayer.eventPickCategory = -1
        eventPlayer.eventOfferChaos = -1
        waitUntil(not eventPlayer.isHoldingButton(Button.INTERACT) or not any([eventPlayer.isHoldingButton(Button.PRIMARY_FIRE), eventPlayer.isHoldingButton(Button.SECONDARY_FIRE), eventPlayer.isHoldingButton(Button.RELOAD)]), 10)
        return
    eventPlayer.eventNextIndex = eventPlayer.eventOffer[eventPlayer.eventPickIndex]
    eventPlayer.eventOffer = []
    eventPlayer.eventOfferDesc = []
    eventPlayer.eventPickCategory = -1
    eventPlayer.eventOfferChaos = -1
    eventPlayer.eventPickPending--
    # 必须真正松开按键才能确认下一次，防止长按跨多次发牌连续确认。
    waitUntil(not eventPlayer.isHoldingButton(Button.INTERACT) or not any([eventPlayer.isHoldingButton(Button.PRIMARY_FIRE), eventPlayer.isHoldingButton(Button.SECONDARY_FIRE), eventPlayer.isHoldingButton(Button.RELOAD)]), 10)


# 选牌期间禁用开火/换弹键，避免确认按键触发武器动作；按住检测仍可用于选牌。
rule "[VishkarEvent]: guard weapon input during pick":
    @Event eachPlayer
    @Team 1
    @Condition len(eventPlayer.eventOffer) > 0
    # 候选跨死亡保留，需显式限定存活，才能在复活后重新触发本规则再次禁用按键。
    @Condition eventPlayer.isAlive()

    eventPlayer.disallowButton(Button.PRIMARY_FIRE)
    eventPlayer.disallowButton(Button.SECONDARY_FIRE)
    eventPlayer.disallowButton(Button.RELOAD)
    waitUntil(len(eventPlayer.eventOffer) == 0 or eventPlayer.isAlive() != true, Math.INFINITY)
    eventPlayer.allowButton(Button.PRIMARY_FIRE)
    eventPlayer.allowButton(Button.SECONDARY_FIRE)
    eventPlayer.allowButton(Button.RELOAD)


# 阵亡不重掷已发出的候选：完整候选（含分类与随附混沌牌）跨死亡保留，复活后继续选同一套牌；
# 发牌中途阵亡的半成品由生成流程的 EVENT_PICK_BUILD_INVALID / lbl_pick_build_abort 清理。


# 顶部标题（含本次分类与待选次数）与按键提示 + 视线上的三张卡片（名字一行、按键与描述一行）。
# 只在有候选、存活、未开菜单且不在结算卡时显示；卡片颜色按当前按住的选项键高亮，与确认键一一对应。
rule "[VishkarEvent]: event pick offer HUD":
    hudSubheader(localPlayer if len(localPlayer.eventOffer) > 0 and localPlayer.menu == 0 and localPlayer.isAlive() and localPlayer.settlementCardEnd == null else null, STR_HUD_EVENT_PICK_TITLE.format(EVENT_PICK_CATEGORY_LABEL(localPlayer.eventPickCategory), localPlayer.eventPickPending), HudPosition.TOP, 3, Color.YELLOW, HudReeval.VISIBILITY_AND_STRING, SpecVisibility.NEVER)
    hudText(localPlayer if len(localPlayer.eventOffer) > 0 and localPlayer.menu == 0 and localPlayer.isAlive() and localPlayer.settlementCardEnd == null else null, null, null, STR_HUD_EVENT_PICK_HINT.format(inputBindingString(Button.INTERACT), inputBindingString(Button.RELOAD), inputBindingString(Button.PRIMARY_FIRE), inputBindingString(Button.SECONDARY_FIRE)), HudPosition.TOP, 4, Color.WHITE, Color.WHITE, Color.WHITE, HudReeval.VISIBILITY_AND_STRING, SpecVisibility.NEVER)

    createInWorldText(localPlayer if len(localPlayer.eventOffer) > 0 and localPlayer.menu == 0 and localPlayer.isAlive() and localPlayer.settlementCardEnd == null else null, EVENT_PICK_CARD_NAME(0), EVENT_PICK_CARD_POSITION(-1.7, 0.4), 2.2, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_STRING_AND_COLOR, Color.YELLOW if EVENT_PICK_CARD_HELD(0) else Color.WHITE, SpecVisibility.NEVER)
    createInWorldText(localPlayer if len(localPlayer.eventOffer) > 0 and localPlayer.menu == 0 and localPlayer.isAlive() and localPlayer.settlementCardEnd == null else null, EVENT_PICK_CARD_DESC(0), EVENT_PICK_CARD_POSITION(-1.7, -0.15), 1.1, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_STRING_AND_COLOR, Color.YELLOW if EVENT_PICK_CARD_HELD(0) else Color.WHITE, SpecVisibility.NEVER)
    createInWorldText(localPlayer if len(localPlayer.eventOffer) > 0 and localPlayer.menu == 0 and localPlayer.isAlive() and localPlayer.settlementCardEnd == null else null, EVENT_PICK_CARD_NAME(1), EVENT_PICK_CARD_POSITION(0, 0.4), 2.2, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_STRING_AND_COLOR, Color.YELLOW if EVENT_PICK_CARD_HELD(1) else Color.WHITE, SpecVisibility.NEVER)
    createInWorldText(localPlayer if len(localPlayer.eventOffer) > 0 and localPlayer.menu == 0 and localPlayer.isAlive() and localPlayer.settlementCardEnd == null else null, EVENT_PICK_CARD_DESC(1), EVENT_PICK_CARD_POSITION(0, -0.15), 1.1, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_STRING_AND_COLOR, Color.YELLOW if EVENT_PICK_CARD_HELD(1) else Color.WHITE, SpecVisibility.NEVER)
    createInWorldText(localPlayer if len(localPlayer.eventOffer) > 0 and localPlayer.menu == 0 and localPlayer.isAlive() and localPlayer.settlementCardEnd == null else null, EVENT_PICK_CARD_NAME(2), EVENT_PICK_CARD_POSITION(1.7, 0.4), 2.2, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_STRING_AND_COLOR, Color.YELLOW if EVENT_PICK_CARD_HELD(2) else Color.WHITE, SpecVisibility.NEVER)
    createInWorldText(localPlayer if len(localPlayer.eventOffer) > 0 and localPlayer.menu == 0 and localPlayer.isAlive() and localPlayer.settlementCardEnd == null else null, EVENT_PICK_CARD_DESC(2), EVENT_PICK_CARD_POSITION(1.7, -0.15), 1.1, Clip.NONE, WorldTextReeval.VISIBILITY_POSITION_STRING_AND_COLOR, Color.YELLOW if EVENT_PICK_CARD_HELD(2) else Color.WHITE, SpecVisibility.NEVER)
