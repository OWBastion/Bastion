#!mainFile "../main.opy"

#Only remove the following directive if the gamemode does not use tricks such as A+0, A*0, "am" == "**", etc which would otherwise be optimized out.
#!optimizeStrict


rule "Init Achievement Data":
    waitUntil(len(titleText) > 0, Math.INFINITY)
    challengeTitleIds = [
        39, # 赌神 在「赌徒：21点」中以 21 点赢得赌局，累计 7 次
    ]

    if classicMapVariant != CLASSIC_MAP_VARIANT_OFF:
        challengeTitleIds = []


# 2026-12-24：挑战 72「祸不单行」、73「闲庭信步」、74「To Be NO.1」随 26.1225.1 停止挑战，移除局内解锁与专属计数；
# 挑战 68「我大受震撼」此前已随先知退役。已获得的称号不受影响（titleCn 索引与称号文本保持不变）。
# dlcTimeChallenge 槽位保持原下标（3=赌神）；槽 0、1、2 保留不再使用。
# 赌神：「赌徒：21点」以 21 点获胜累计达标即解锁，计数 dlcTimeChallenge[3] 由 21点 settle 累加。
rule "[VishkarEvent]: Challenge 39 Track (GOD_GAMBLER)":
    @Event eachPlayer
    @Team 1
    @Condition hashTag
    @Condition len(challengeTitleIds) != 0
    @Condition eventPlayer.dlcTimeChallenge[3] >= EVT_MECH_29_CHALLENGE_WINS
    @Condition 39 not in eventPlayer.earnedAchievements

    eventPlayer.unlockAchievement(39)
