#!mainFile "../../../main.opy"

#Only remove the following directive if the gamemode does not use tricks such as A+0, A*0, "am" == "**", etc which would otherwise be optimized out.
#!optimizeStrict

# Event: EventId.GAMBLER_SHORT_INVESTMENT (已退役)
# 2026-12-24：强制下一事件系统下线，依赖它的本事件退出活跃事件池；保留 EventId 值不变。
# 本文件保留为下线记录，规则禁用且不参与聚合 include。

rule "[VishkarEvent]: 赌徒：短期投资 (交易)":
    @Disabled
