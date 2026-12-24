#!mainFile "../main.opy"

#Only remove the following directive if the gamemode does not use tricks such as A+0, A*0, "am" == "**", etc which would otherwise be optimized out.
#!optimizeStrict
# 保留迁移前发射规则名 "[Core] ..." 前缀不变
#!rulePrefix "Core"

rule "Reset to control respawn":
    @Event eachPlayer
    @Team 1
    @Condition controlRespawnPosition != null
    @Condition eventPlayer.hasSpawned()
    @Condition eventPlayer.isAlive()
    @Condition eventPlayer.isInSpawnRoom()
    @Condition controlRespawnPosition[eventPlayer.controlJumpIndex]
    @Condition (any([controlRespawnAxis == 0 and abs(eventPlayer.getPosition().x - controlRespawnPosition[eventPlayer.controlJumpIndex].x) >= controlRespawnAxisThreshold, controlRespawnAxis == 1 and abs(eventPlayer.getPosition().y - controlRespawnPosition[eventPlayer.controlJumpIndex].y) >= controlRespawnAxisThreshold, controlRespawnAxis == 2 and abs(eventPlayer.getPosition().z - controlRespawnPosition[eventPlayer.controlJumpIndex].z) >= controlRespawnAxisThreshold])) == true

    eventPlayer.teleport(controlRespawnPosition[eventPlayer.controlJumpIndex])
    eventPlayer.setFacing(directionTowards(eventPlayer.getEyePosition(), controlJumpPosition[eventPlayer.controlJumpIndex].getPosition()), Relativity.TO_WORLD)
    wait(0.032)


rule "Advance control jump":
    @Event eachPlayer
    @Team 1
    @Condition controlRespawnPosition != null
    @Condition eventPlayer.hasSpawned()
    @Condition eventPlayer.isAlive()
    @Condition not eventPlayer.isInSpawnRoom()
    @Condition eventPlayer.isMoving()
    @Condition controlJumpPosition[eventPlayer.controlJumpIndex]
    #@Condition eventPlayer.getPosition().y >= controlJumpPosition[eventPlayer.controlJumpIndex].y
    #@Condition distance(eventPlayer.getPosition() * vect(1, 0, 1), controlJumpPosition[eventPlayer.controlJumpIndex] * vect(1, 0, 1)) <= 4

    wait(0.032, Wait.ABORT_WHEN_FALSE)
    wait(0.2)
    if (eventPlayer.getPosition().y >= controlJumpPosition[eventPlayer.controlJumpIndex].y):
        if distance(eventPlayer.getPosition() * vect(1, 0, 1), controlJumpPosition[eventPlayer.controlJumpIndex] * vect(1, 0, 1)) <= 4:
            eventPlayer.controlJumpIndex++
            wait()
            if any([eventPlayer.hasStatus(Status.PHASED_OUT), eventPlayer.hasStatus(Status.INVINCIBLE)]):
                goto lbl_1
            eventPlayer.setStatusEffect(null, Status.PHASED_OUT, 0.5)
            eventPlayer.setStatusEffect(null, Status.INVINCIBLE, 0.5)
            lbl_1:
            eventPlayer.teleport(controlRespawnPosition[eventPlayer.controlJumpIndex])
            eventPlayer.setFacing(directionTowards(eventPlayer.getEyePosition(), controlJumpPosition[eventPlayer.controlJumpIndex].getPosition()), Relativity.TO_WORLD)
            wait(2.16)
    lbl_0:
    loop()
