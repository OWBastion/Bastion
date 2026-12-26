#!mainFile "../main.opy"

#Only remove the following directive if the gamemode does not use tricks such as A+0, A*0, "am" == "**", etc which would otherwise be optimized out.
#!optimizeStrict

rule "[VishkarEvent]: Challenge 75 Track (TRANSMUTE_BUFF_MECH_STREAK)":
    @Event eachPlayer
    @Team 1
    @Condition difficulty == 5
    @Condition classicMapVariant == CLASSIC_MAP_VARIANT_OFF
    @Condition hashTag
    @Condition 75 not in eventPlayer.earnedAchievements
    @Condition eventPlayer.dlcTimeChallenge[0] >= EVT_CHAOS_TRANSMUTE_CHALLENGE_STREAK

    eventPlayer.unlockAchievement(75)
