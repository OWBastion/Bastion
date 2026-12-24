#!mainFile "../../main.opy"

#Only remove the following directive if the gamemode does not use tricks such as A+0, A*0, "am" == "**", etc which would otherwise be optimized out.
#!optimizeStrict

subroutine computePermanentAttributeDelta
subroutine applyPermanentAttributeDelta
subroutine rollRandomPermanentAttribute
subroutine rollOpposingPermanentAttribute
subroutine reportPermanentAttributeChange
subroutine redistributePandoraAttributes

# 永久属性公共层：心之钢层数 / 移速% / 治疗强度% / 伤害减免% 的上下限、随机抽取、应用与显示统一在此；
# 事件只提供方向与单步数值，不直接写 heart_steel 或 mod_*_perma（历史事件仍可自行读写，本层按单调移动兼容其越界值）。
# 方向规则：正向只在数值未达上限时前进并截到上限；负向只在数值未达下限时后退并截到下限。
# 起始值若已在区间外（历史事件/镜像反转导致），正向不再外扩，负向只按步长向区间回收，不会被瞬间拉回边界。
# 减伤以 DR = -mod_dmg_perma 表示（mod_dmg_perma 为负即减伤）。
# 结果：eventPlayer.attributeApplied = 实际生效的带符号增量（0 表示被上下限挡住/不可移动）。

enum PermanentAttribute:
    HEART_STEEL = 0
    SPEED
    HEAL
    DMG_REDUCTION
    COUNT

# 属性点上限（单位）：1 单位 = 10 层心之钢 = 8% 移速 = 20% 治疗强度 = 4% 减伤
macro ATTR_CAP_UNITS(index):
    (EVT_ATTR_HEART_STEEL_CAP / EVT_PANDORA_HEART_STEEL_PER_UNIT if (index) == PermanentAttribute.HEART_STEEL else EVT_ATTR_SPEED_MAX / EVT_PANDORA_SPEED_PER_UNIT if (index) == PermanentAttribute.SPEED else EVT_ATTR_HEAL_MAX / EVT_PANDORA_HEAL_PER_UNIT if (index) == PermanentAttribute.HEAL else EVT_ATTR_DR_MAX / EVT_PANDORA_DR_PER_UNIT)

# 属性叠属性单步数值（带方向符号）
macro ATTR_STEP_DELTA(index, sign):
    ((EVT_ATTR_HEART_STEEL_STEP if (index) == PermanentAttribute.HEART_STEEL else EVT_ATTR_SPEED_STEP if (index) == PermanentAttribute.SPEED else EVT_ATTR_HEAL_STEP if (index) == PermanentAttribute.HEAL else EVT_ATTR_DR_STEP) * (sign))

# 奥利维娅的礼物小奖励（带方向符号：1 = 增益）
macro ATTR_OLIVIA_DELTA(index, sign):
    ((EVT_OLIVIA_GIFT_HEART_STEEL if (index) == PermanentAttribute.HEART_STEEL else EVT_OLIVIA_GIFT_SPEED if (index) == PermanentAttribute.SPEED else EVT_OLIVIA_GIFT_HEAL if (index) == PermanentAttribute.HEAL else EVT_OLIVIA_GIFT_DR) * (sign))

# 提示显示数值统一保留 1 位小数
macro ATTR_DISPLAY(value):
    (round((value) * 10) / 10)

# 某属性当前是否还能按方向移动（用于属性叠属性：机制的两项配对与排除）
macro ATTR_CAN_GAIN(index):
    (((index) == PermanentAttribute.HEART_STEEL and eventPlayer.heart_steel[HeartSteelData.STACKS] < EVT_ATTR_HEART_STEEL_CAP) or ((index) == PermanentAttribute.SPEED and eventPlayer.mod_speed_perma < EVT_ATTR_SPEED_MAX) or ((index) == PermanentAttribute.HEAL and eventPlayer.mod_heal_perma < EVT_ATTR_HEAL_MAX) or ((index) == PermanentAttribute.DMG_REDUCTION and negToPos(eventPlayer.mod_dmg_perma) < EVT_ATTR_DR_MAX))
macro ATTR_CAN_LOSE(index):
    (((index) == PermanentAttribute.HEART_STEEL and eventPlayer.heart_steel[HeartSteelData.STACKS] > 0) or ((index) == PermanentAttribute.SPEED and eventPlayer.mod_speed_perma > EVT_ATTR_SPEED_MIN) or ((index) == PermanentAttribute.HEAL and eventPlayer.mod_heal_perma > EVT_ATTR_HEAL_MIN) or ((index) == PermanentAttribute.DMG_REDUCTION and negToPos(eventPlayer.mod_dmg_perma) > EVT_ATTR_DR_MIN))

# 期望输入：eventPlayer.attributeIndex = 属性，eventPlayer.attributeDelta = 带符号增减量（属性显示单位）。
# 只改数值，不刷新生命/面板；批量重分配由调用方统一刷新。
def computePermanentAttributeDelta():
    @Name "[VishkarEvent]: compute permanent attribute delta"

    eventPlayer.attributeApplied = 0
    if eventPlayer.attributeIndex == PermanentAttribute.HEART_STEEL:
        if eventPlayer.attributeDelta > 0 and eventPlayer.heart_steel[HeartSteelData.STACKS] < EVT_ATTR_HEART_STEEL_CAP:
            eventPlayer.attributeApplied = min(eventPlayer.attributeDelta, EVT_ATTR_HEART_STEEL_CAP - eventPlayer.heart_steel[HeartSteelData.STACKS])
        elif eventPlayer.attributeDelta < 0 and eventPlayer.heart_steel[HeartSteelData.STACKS] > 0:
            eventPlayer.attributeApplied = -min(negToPos(eventPlayer.attributeDelta), eventPlayer.heart_steel[HeartSteelData.STACKS])
        eventPlayer.heart_steel[HeartSteelData.STACKS] += eventPlayer.attributeApplied
    elif eventPlayer.attributeIndex == PermanentAttribute.SPEED:
        if eventPlayer.attributeDelta > 0 and eventPlayer.mod_speed_perma < EVT_ATTR_SPEED_MAX:
            eventPlayer.attributeApplied = min(eventPlayer.attributeDelta, EVT_ATTR_SPEED_MAX - eventPlayer.mod_speed_perma)
        elif eventPlayer.attributeDelta < 0 and eventPlayer.mod_speed_perma > EVT_ATTR_SPEED_MIN:
            eventPlayer.attributeApplied = -min(negToPos(eventPlayer.attributeDelta), eventPlayer.mod_speed_perma - EVT_ATTR_SPEED_MIN)
        eventPlayer.mod_speed_perma += eventPlayer.attributeApplied
    elif eventPlayer.attributeIndex == PermanentAttribute.HEAL:
        if eventPlayer.attributeDelta > 0 and eventPlayer.mod_heal_perma < EVT_ATTR_HEAL_MAX:
            eventPlayer.attributeApplied = min(eventPlayer.attributeDelta, EVT_ATTR_HEAL_MAX - eventPlayer.mod_heal_perma)
        elif eventPlayer.attributeDelta < 0 and eventPlayer.mod_heal_perma > EVT_ATTR_HEAL_MIN:
            eventPlayer.attributeApplied = -min(negToPos(eventPlayer.attributeDelta), eventPlayer.mod_heal_perma - EVT_ATTR_HEAL_MIN)
        eventPlayer.mod_heal_perma += eventPlayer.attributeApplied
    elif eventPlayer.attributeIndex == PermanentAttribute.DMG_REDUCTION:
        # DR = -mod_dmg_perma：正向让 mod_dmg_perma 更负，负向让 mod_dmg_perma 向 0 回收
        if eventPlayer.attributeDelta > 0 and negToPos(eventPlayer.mod_dmg_perma) < EVT_ATTR_DR_MAX:
            eventPlayer.attributeApplied = min(eventPlayer.attributeDelta, EVT_ATTR_DR_MAX - negToPos(eventPlayer.mod_dmg_perma))
        elif eventPlayer.attributeDelta < 0 and negToPos(eventPlayer.mod_dmg_perma) > EVT_ATTR_DR_MIN:
            eventPlayer.attributeApplied = -min(negToPos(eventPlayer.attributeDelta), negToPos(eventPlayer.mod_dmg_perma) - EVT_ATTR_DR_MIN)
        eventPlayer.mod_dmg_perma -= eventPlayer.attributeApplied

# 单属性应用：算增量后按属性刷新最大生命（心之钢）或面板（其余三项）
def applyPermanentAttributeDelta():
    @Name "[VishkarEvent]: apply permanent attribute delta"

    computePermanentAttributeDelta()
    if eventPlayer.attributeApplied != 0:
        if eventPlayer.attributeIndex == PermanentAttribute.HEART_STEEL:
            setPlayerHP()
        else:
            updatePlayerStats()

# 在仍可朝 eventPlayer.attributeDelta 符号方向移动的属性中均匀随机一项；无可用属性时 attributeIndex = -1。
def rollRandomPermanentAttribute():
    @Name "[VishkarEvent]: roll random permanent attribute"

    eventPlayer.attributeChoices = []
    if eventPlayer.attributeDelta > 0:
        if eventPlayer.heart_steel[HeartSteelData.STACKS] < EVT_ATTR_HEART_STEEL_CAP:
            eventPlayer.attributeChoices.append(PermanentAttribute.HEART_STEEL)
        if eventPlayer.mod_speed_perma < EVT_ATTR_SPEED_MAX:
            eventPlayer.attributeChoices.append(PermanentAttribute.SPEED)
        if eventPlayer.mod_heal_perma < EVT_ATTR_HEAL_MAX:
            eventPlayer.attributeChoices.append(PermanentAttribute.HEAL)
        if negToPos(eventPlayer.mod_dmg_perma) < EVT_ATTR_DR_MAX:
            eventPlayer.attributeChoices.append(PermanentAttribute.DMG_REDUCTION)
    else:
        if eventPlayer.heart_steel[HeartSteelData.STACKS] > 0:
            eventPlayer.attributeChoices.append(PermanentAttribute.HEART_STEEL)
        if eventPlayer.mod_speed_perma > EVT_ATTR_SPEED_MIN:
            eventPlayer.attributeChoices.append(PermanentAttribute.SPEED)
        if eventPlayer.mod_heal_perma > EVT_ATTR_HEAL_MIN:
            eventPlayer.attributeChoices.append(PermanentAttribute.HEAL)
        if negToPos(eventPlayer.mod_dmg_perma) > EVT_ATTR_DR_MIN:
            eventPlayer.attributeChoices.append(PermanentAttribute.DMG_REDUCTION)
    eventPlayer.attributeIndex = -1
    if len(eventPlayer.attributeChoices) > 0:
        eventPlayer.attributeIndex = random.choice(eventPlayer.attributeChoices)

# 属性叠属性：机制：在同时存在可提升属性与另一项可降低属性时，随机选出一对不同的 (提升, 降低)；
# 选择结果存入 attributeGainIndex / attributeLossIndex（-1 表示无可配对）。
# 先枚举可作为提升项且仍给降低项留出其他选择的属性，再在其未选中的可降低属性里等概率抽取。
def rollOpposingPermanentAttribute():
    @Name "[VishkarEvent]: roll opposing permanent attributes"

    eventPlayer.attributeGainIndex = -1
    eventPlayer.attributeLossIndex = -1
    eventPlayer.attributeChoices = []
    for eventPlayer.attributeLoopCount in range(4):
        eventPlayer.attributeIndex = eventPlayer.attributeLoopCount
        if ATTR_CAN_GAIN(eventPlayer.attributeIndex) and any([
            eventPlayer.attributeIndex != PermanentAttribute.HEART_STEEL and ATTR_CAN_LOSE(PermanentAttribute.HEART_STEEL),
            eventPlayer.attributeIndex != PermanentAttribute.SPEED and ATTR_CAN_LOSE(PermanentAttribute.SPEED),
            eventPlayer.attributeIndex != PermanentAttribute.HEAL and ATTR_CAN_LOSE(PermanentAttribute.HEAL),
            eventPlayer.attributeIndex != PermanentAttribute.DMG_REDUCTION and ATTR_CAN_LOSE(PermanentAttribute.DMG_REDUCTION)
        ]):
            eventPlayer.attributeChoices.append(eventPlayer.attributeIndex)
    if len(eventPlayer.attributeChoices) == 0:
        return
    eventPlayer.attributeGainIndex = random.choice(eventPlayer.attributeChoices)
    eventPlayer.attributeChoices = []
    for eventPlayer.attributeLoopCount in range(4):
        if eventPlayer.attributeLoopCount != eventPlayer.attributeGainIndex and ATTR_CAN_LOSE(eventPlayer.attributeLoopCount):
            eventPlayer.attributeChoices.append(eventPlayer.attributeLoopCount)
    eventPlayer.attributeLossIndex = random.choice(eventPlayer.attributeChoices)

# 按实际生效增量输出属性变化提示；增量为 0 时统一提示无可用属性。
def reportPermanentAttributeChange():
    @Name "[VishkarEvent]: report permanent attribute change"

    if eventPlayer.attributeApplied == 0:
        smallMessage(eventPlayer, STR_MSG_ATTR_NONE.format(iconString(Icon.WARNING)))
    elif eventPlayer.attributeIndex == PermanentAttribute.HEART_STEEL:
        smallMessage(eventPlayer, STR_MSG_ATTR_HEART_STEEL.format(abilityIconString(Hero.MAUGA, Button.ABILITY_2), "+" if eventPlayer.attributeApplied > 0 else "", ATTR_DISPLAY(eventPlayer.attributeApplied), ATTR_DISPLAY(eventPlayer.heart_steel[HeartSteelData.STACKS])))
    elif eventPlayer.attributeIndex == PermanentAttribute.SPEED:
        smallMessage(eventPlayer, STR_MSG_ATTR_SPEED.format(abilityIconString(Hero.SOLDIER, Button.ABILITY_1), "+" if eventPlayer.attributeApplied > 0 else "", ATTR_DISPLAY(eventPlayer.attributeApplied), ATTR_DISPLAY(eventPlayer.mod_speed_perma)))
    elif eventPlayer.attributeIndex == PermanentAttribute.HEAL:
        smallMessage(eventPlayer, STR_MSG_ATTR_HEAL.format(abilityIconString(Hero.MERCY, Button.ULTIMATE), "+" if eventPlayer.attributeApplied > 0 else "", ATTR_DISPLAY(eventPlayer.attributeApplied), ATTR_DISPLAY(eventPlayer.mod_heal_perma)))
    else:
        smallMessage(eventPlayer, STR_MSG_ATTR_DR.format(abilityIconString(Hero.HAZARD, Button.SECONDARY_FIRE), "+" if eventPlayer.attributeApplied > 0 else "", ATTR_DISPLAY(eventPlayer.attributeApplied), ATTR_DISPLAY(negToPos(eventPlayer.mod_dmg_perma))))

# 潘多拉的魔盒：把当前四项永久属性按固定换算折算成点数后随机重分，总点数守恒。
# 边界规则：
#   - 净点数 <= 0：不改动并提示（避免把负数属性或空气变成点数）；
#   - 净点数 > 总容量 31.75 单位：不改动并提示（不强行截断超出上限的历史属性）；
#   - 负属性按负点数计入净额，重分后四项都落在各自区间内；
#   - 随机顺序 + 前 3 项按随机比例切分 + 末项收尾，剩余额度按同一随机顺序补满，单次 4 步有界循环，不产生死循环。
def redistributePandoraAttributes():
    @Name "[VishkarEvent]: redistribute pandora attributes"

    eventPlayer.attributeBefore = [
        eventPlayer.heart_steel[HeartSteelData.STACKS],
        eventPlayer.mod_speed_perma,
        negToPos(eventPlayer.mod_dmg_perma),
        eventPlayer.mod_heal_perma
    ]
    eventPlayer.attributeRemaining = PANDORA_ATTRIBUTE_POINTS(eventPlayer)
    if eventPlayer.attributeRemaining <= 0:
        smallMessage(eventPlayer, STR_MSG_PANDORA_EMPTY.format(abilityIconString(Hero.SOMBRA, Button.ULTIMATE)))
        return
    if eventPlayer.attributeRemaining > EVT_PANDORA_MAX_POINTS:
        smallMessage(eventPlayer, STR_MSG_PANDORA_OVERFLOW.format(abilityIconString(Hero.SOMBRA, Button.ULTIMATE)))
        return

    # 随机排列四项属性（0..3）
    eventPlayer.attributeChoices = [PermanentAttribute.HEART_STEEL, PermanentAttribute.SPEED, PermanentAttribute.HEAL, PermanentAttribute.DMG_REDUCTION]
    for eventPlayer.attributeLoopCount in range(4):
        eventPlayer.attributeIndex = random.randint(eventPlayer.attributeLoopCount, 3)
        eventPlayer.attributeDelta = eventPlayer.attributeChoices[eventPlayer.attributeLoopCount]
        eventPlayer.attributeChoices[eventPlayer.attributeLoopCount] = eventPlayer.attributeChoices[eventPlayer.attributeIndex]
        eventPlayer.attributeChoices[eventPlayer.attributeIndex] = eventPlayer.attributeDelta

    eventPlayer.attributeAllocation = [0, 0, 0, 0]
    # 前 3 项各取剩余点数的随机比例（不超过各自上限），第 4 项收下剩余（不超过上限）
    for eventPlayer.attributeLoopCount in range(3):
        eventPlayer.attributeIndex = eventPlayer.attributeChoices[eventPlayer.attributeLoopCount]
        eventPlayer.attributeDelta = min(ATTR_CAP_UNITS(eventPlayer.attributeIndex), eventPlayer.attributeRemaining * random.uniform(0, 1))
        eventPlayer.attributeAllocation[eventPlayer.attributeIndex] = eventPlayer.attributeDelta
        eventPlayer.attributeRemaining -= eventPlayer.attributeDelta
    eventPlayer.attributeIndex = eventPlayer.attributeChoices[3]
    eventPlayer.attributeDelta = min(ATTR_CAP_UNITS(eventPlayer.attributeIndex), eventPlayer.attributeRemaining)
    eventPlayer.attributeAllocation[eventPlayer.attributeIndex] = eventPlayer.attributeDelta
    eventPlayer.attributeRemaining -= eventPlayer.attributeDelta
    # 剩余额度按随机顺序一次性补满（总容量 >= 总点数保证一遍足够）
    for eventPlayer.attributeLoopCount in range(4):
        eventPlayer.attributeIndex = eventPlayer.attributeChoices[eventPlayer.attributeLoopCount]
        eventPlayer.attributeDelta = min(ATTR_CAP_UNITS(eventPlayer.attributeIndex) - eventPlayer.attributeAllocation[eventPlayer.attributeIndex], max(0, eventPlayer.attributeRemaining))
        eventPlayer.attributeAllocation[eventPlayer.attributeIndex] += eventPlayer.attributeDelta
        eventPlayer.attributeRemaining -= eventPlayer.attributeDelta

    # 目标值都在合法区间内，经公共夹取层落位
    eventPlayer.attributeIndex = PermanentAttribute.HEART_STEEL
    eventPlayer.attributeDelta = eventPlayer.attributeAllocation[PermanentAttribute.HEART_STEEL] * EVT_PANDORA_HEART_STEEL_PER_UNIT - eventPlayer.heart_steel[HeartSteelData.STACKS]
    computePermanentAttributeDelta()
    eventPlayer.attributeIndex = PermanentAttribute.SPEED
    eventPlayer.attributeDelta = eventPlayer.attributeAllocation[PermanentAttribute.SPEED] * EVT_PANDORA_SPEED_PER_UNIT - eventPlayer.mod_speed_perma
    computePermanentAttributeDelta()
    eventPlayer.attributeIndex = PermanentAttribute.HEAL
    eventPlayer.attributeDelta = eventPlayer.attributeAllocation[PermanentAttribute.HEAL] * EVT_PANDORA_HEAL_PER_UNIT - eventPlayer.mod_heal_perma
    computePermanentAttributeDelta()
    eventPlayer.attributeIndex = PermanentAttribute.DMG_REDUCTION
    eventPlayer.attributeDelta = eventPlayer.attributeAllocation[PermanentAttribute.DMG_REDUCTION] * EVT_PANDORA_DR_PER_UNIT - negToPos(eventPlayer.mod_dmg_perma)
    computePermanentAttributeDelta()

    updatePlayerStats()
    setPlayerHP()
    smallMessage(eventPlayer, STR_MSG_PANDORA_RESULT.format(
        iconString(Icon.DIAMOND),
        ATTR_DISPLAY(eventPlayer.attributeBefore[0]), ATTR_DISPLAY(eventPlayer.heart_steel[HeartSteelData.STACKS]),
        ATTR_DISPLAY(eventPlayer.attributeBefore[1]), ATTR_DISPLAY(eventPlayer.mod_speed_perma),
        ATTR_DISPLAY(eventPlayer.attributeBefore[2]), ATTR_DISPLAY(negToPos(eventPlayer.mod_dmg_perma)),
        ATTR_DISPLAY(eventPlayer.attributeBefore[3]), ATTR_DISPLAY(eventPlayer.mod_heal_perma)
    ))
