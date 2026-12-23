#!mainFile "../main.opy"

#Only remove the following directive if the gamemode does not use tricks such as A+0, A*0, "am" == "**", etc which would otherwise be optimized out.
#!optimizeStrict


rule "Init Achievement Data":
    waitUntil(len(titleText) > 0, Math.INFINITY)
    challengeTitleIds = [
        72, # TITLE_5E15AB66 祸不单行 在「命运赋格曲」的单次事件内承受至少 3 次实际结算的延迟伤害，并到达终点
        73, # TITLE_78561F19 闲庭信步 在「命运变奏曲」的单次事件内 heroNumber 增加至少 4
        74, # TITLE_DE83386D To Be NO.1 在「赌徒：赢家通吃」中单次赢得至少 800 层心之钢
        39, # 赌神 在「赌徒：21点」中以 21 点赢得赌局，累计 7 次
    ]

    if classicMapVariant != CLASSIC_MAP_VARIANT_OFF:
        challengeTitleIds = []


# 2026-12-24：挑战 68「我大受震撼」依赖已退役的先知与 eventNextIndex 首观测逻辑，随先知一并移除。
# dlcTimeChallenge 槽位保持原下标（1=祸不单行, 2=To Be NO.1, 3=赌神）；槽 0 保留不再使用。
# 闲庭信步：命运变奏曲开始时在 eventMissionGoal 记录 heroNumber + 1 作基准，事件内 heroNumber 增量达标即解锁。
rule "[VishkarEvent]: Challenge 73 Track (TITLE_78561F19)":
    @Event eachPlayer
    @Team 1
    @Condition hashTag
    @Condition len(challengeTitleIds) != 0
    @Condition eventPlayer.eventId == EventId.FATE_VARIATION
    @Condition eventPlayer.eventMissionGoal > 0
    @Condition eventPlayer.heroNumber + 1 - eventPlayer.eventMissionGoal >= EVT_39_CHALLENGE_HERO_CLEARS
    @Condition 73 not in eventPlayer.earnedAchievements

    eventPlayer.unlockAchievement(73)

# 祸不单行：命运赋格曲每次实际结算延迟伤害计数 dlcTimeChallenge[1]，死亡清零；
# 事件内计数达标且 heroNumber 相对事件开始时增加（或通关）即解锁，基准 eventMissionGoal 由命运赋格曲开始规则记录。
rule "[VishkarEvent]: Challenge 72 Track (TITLE_5E15AB66)":
    @Event eachPlayer
    @Team 1
    @Condition hashTag
    @Condition len(challengeTitleIds) != 0
    @Condition eventPlayer.eventId == EventId.FATE_FUGUE
    @Condition eventPlayer.eventMissionGoal > 0
    @Condition eventPlayer.dlcTimeChallenge[1] >= EVT_DEBUFF_26_CHALLENGE_HITS
    @Condition eventPlayer.heroNumber + 1 - eventPlayer.eventMissionGoal >= 1 or eventPlayer.isWinner
    @Condition 72 not in eventPlayer.earnedAchievements

    eventPlayer.unlockAchievement(72)

rule "[VishkarEvent]: Challenge 72 Reset (TITLE_5E15AB66)":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.dlcTimeChallenge[1] != 0
    @Condition eventPlayer.eventId != EventId.FATE_FUGUE

    eventPlayer.dlcTimeChallenge[1] = 0

rule "[VishkarEvent]: Challenge 72 Death Reset (TITLE_5E15AB66)":
    @Event playerDied
    @Team 1
    @Condition eventPlayer.eventId == EventId.FATE_FUGUE
    @Condition eventPlayer.dlcTimeChallenge[1] != 0

    eventPlayer.dlcTimeChallenge[1] = 0

# To Be NO.1：赢家通吃赢得奖池达标时置位 dlcTimeChallenge[2]，解锁后立即复位。
rule "[VishkarEvent]: Challenge 74 Track (TITLE_DE83386D)":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.dlcTimeChallenge[2] == 1

    if hashTag and len(challengeTitleIds) != 0 and 74 not in eventPlayer.earnedAchievements:
        eventPlayer.unlockAchievement(74)
    eventPlayer.dlcTimeChallenge[2] = 0

# 赌神：「赌徒：21点」以 21 点获胜累计达标即解锁，计数 dlcTimeChallenge[3] 由 21点 settle 累加。
rule "[VishkarEvent]: Challenge 39 Track (GOD_GAMBLER)":
    @Event eachPlayer
    @Team 1
    @Condition hashTag
    @Condition len(challengeTitleIds) != 0
    @Condition eventPlayer.dlcTimeChallenge[3] >= EVT_MECH_29_CHALLENGE_WINS
    @Condition 39 not in eventPlayer.earnedAchievements

    eventPlayer.unlockAchievement(39)
