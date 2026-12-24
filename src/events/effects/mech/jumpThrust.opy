#!mainFile "../../../main.opy"

#Only remove the following directive if the gamemode does not use tricks such as A+0, A*0, "am" == "**", etc which would otherwise be optimized out.
#!optimizeStrict

# Event: EventId.JUMP_THRUST (已退役)
# 2026-12-24：自选事件平衡调整移除「屁动力」，退出活跃目录与聚合 include；保留 EventId 值不变。
# 本文件保留为下线记录，规则禁用且不参与聚合 include。

rule "[VishkarEvent]: 屁动力":
    @Disabled
