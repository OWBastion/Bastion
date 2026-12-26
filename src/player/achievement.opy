#!mainFile "../main.opy"

#Only remove the following directive if the gamemode does not use tricks such as A+0, A*0, "am" == "**", etc which would otherwise be optimized out.
#!optimizeStrict

# 2026-12-26：赌神（39）已不在平台进行中成就列表，移除局内解锁与 21 点计数；68/72/73/74 此前已退役。
# 已获得的称号不受影响（titleCn 索引与称号文本保持不变）。
# 当前挑战 75「不能放弃质变的理由」（TITLE_623EE4828BF7405C9B5897227F4C83F0，平台登记 26.1225.1，有效期至 2027-01-31）：
# 地狱难度单局内「混沌：质变」连续随机到增益/机制事件满 EVT_CHAOS_TRANSMUTE_CHALLENGE_STREAK 次解锁，随到减益重新计数。
# dlcTimeChallenge 复用固定槽位 0（不新增 playervar）；重置进度（resetPlayerProgressState）与进场初始化（initPlayerEventState）清零。
rule "[VishkarEvent]: Challenge 75 Track (TRANSMUTE_BUFF_MECH_STREAK)":
    @Event eachPlayer
    @Team 1
    @Condition difficulty == 5
    @Condition classicMapVariant == CLASSIC_MAP_VARIANT_OFF
    @Condition hashTag
    @Condition 75 not in eventPlayer.earnedAchievements
    @Condition eventPlayer.dlcTimeChallenge[0] >= EVT_CHAOS_TRANSMUTE_CHALLENGE_STREAK

    eventPlayer.unlockAchievement(75)
