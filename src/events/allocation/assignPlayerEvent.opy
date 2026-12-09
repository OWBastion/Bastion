#!mainFile "../../main.opy"

#Only remove the following directive if the gamemode does not use tricks such as A+0, A*0, "am" == "**", etc which would otherwise be optimized out.
#!optimizeStrict

# 事件不再按计时器掷骰：只有玩家用掉一次自选（eventPickPending，见 eventPickOffer.opy）并把结果写入
# 承诺槽 eventNextIndex 之后，本规则才把它交给 setPlayerEvent 兑现。没有承诺就没有事件。


# 事件详情底部留白：TOP 20 的空文本把事件详情区撑到屏幕下方，与自选无关，每名玩家建一次。
rule "[VishkarEvent]: create event detail pad":
    @Event eachPlayer
    @Team 1
    @Condition eventPlayer.hudTextId == null

    eventPlayer.hudText = ""
    hudText(eventPlayer, null, "{0}".format(HUD_PAD_BOTTOM), eventPlayer.hudText, HudPosition.TOP, 20, Color.WHITE, Color.WHITE, Color.WHITE, HudReeval.VISIBILITY_AND_STRING)
    eventPlayer.hudTextId = getLastCreatedText()


rule "[VishkarEvent]: apply picked event":
    @Event eachPlayer
    @Team 1
    @Condition getNumberOfPlayers(Team.2) == len(bastionPosition)
    @Condition all([vishkarEventActivated, eventPlayer.hasSpawned(), eventPlayer.eventId == -1, eventPlayer.eventNextIndex != -1]) == true
    @Condition eventPlayer.eventCompatibleBasePool != null
    @Condition PROFILE_EVENT_PLAYER_ELIGIBLE(eventPlayer)

    wait(getAverageServerLoad() * 0.00032)
    # eventNextIndex 的资格门槛在玩家确认时已判定；承诺一旦作出就只做 Unique 兜底（见 setPlayerEvent）。
    setPlayerEvent()
    waitUntil(eventPlayer.eventId == -1 or eventPlayer.eventEndTime <= getTotalTimeElapsed(), Math.INFINITY)
    wait(getAverageServerLoad() * 0.00032)
    if eventPlayer.eventId != -1 and eventPlayer.eventEndTime <= getTotalTimeElapsed():
        clearPlayerEvent()
