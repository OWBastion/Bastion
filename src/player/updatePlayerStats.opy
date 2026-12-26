#!mainFile "../main.opy"

#Only remove the following directive if the gamemode does not use tricks such as A+0, A*0, "am" == "**", etc which would otherwise be optimized out.
#!optimizeStrict

subroutine updatePlayerStats

# 治疗强度同时作用于造成治疗与受到治疗；禁疗标记覆盖任何正治疗强度，避免被高额治疗强度抵消
def updatePlayerStats():
    @Name "[VishkarEvent]: update Player Stats"
    
    eventPlayer.setMoveSpeed(100 + eventPlayer.mod_speed_perma + eventPlayer.mod_speed_event)
    eventPlayer.setDamageReceived(max(1, 100 + eventPlayer.mod_dmg_perma + eventPlayer.mod_dmg_taken))
    if eventPlayer.mod_heal_event <= EVT_HEAL_BAN_THRESHOLD:
        eventPlayer.setHealingDealt(100 + eventPlayer.mod_heal_event)
    else:
        eventPlayer.setHealingDealt(100 + eventPlayer.mod_heal_perma + eventPlayer.mod_heal_event)
    if eventPlayer.heal_recv <= EVT_HEAL_BAN_THRESHOLD:
        eventPlayer.setHealingReceived(100 + eventPlayer.heal_recv)
    else:
        eventPlayer.setHealingReceived(100 + eventPlayer.mod_heal_perma + eventPlayer.heal_recv)
    eventPlayer.setKnockbackReceived(100 + eventPlayer.knockback)
