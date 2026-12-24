#!mainFile "../../../main.opy"

#Only remove the following directive if the gamemode does not use tricks such as A+0, A*0, "am" == "**", etc which would otherwise be optimized out.
#!optimizeStrict

# Event: EventId.PROPHET (已退役)
# 2026-12-24：先知退出活跃事件池，事件映射与成就挑战 68 同步移除；保留 EventId 值不变。
# 本文件保留为下线记录，规则禁用且不参与聚合 include。

rule "[VishkarEvent]: 先知":
    @Disabled
