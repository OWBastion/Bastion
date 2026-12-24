#!mainFile "../../../main.opy"

#Only remove the following directive if the gamemode does not use tricks such as A+0, A*0, "am" == "**", etc which would otherwise be optimized out.
#!optimizeStrict

# Event: EventId.GAMBLER_SPEED_CHALLENGE (已退役)
# 2026-12-24：平台已移除「赌徒：竞速挑战」，本地同步退出活跃目录与聚合 include；保留 EventId 值不变。
# 本文件保留为下线记录，规则禁用且不参与聚合 include。

rule "[VishkarEvent]: 赌徒：竞速挑战":
    @Disabled
