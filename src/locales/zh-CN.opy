

# 核心信息
#!define STR_MODE_NAME "躲避堡垒3"
#!define STR_MODE_CODE "国服代码【SVMQK】| 亚服【1ACCZ】"

# 描述文本 - 标题与状态
#!define STR_DESC_EVENT_STATUS "随机事件 6.0 混乱将至"
#!define STR_DESC_GAMEPLAY_TAG "经典躲避堡垒逃脱+自选事件组合！"

# 描述文本 - 元数据
#!define STR_DESC_LAST_UPDATE_PREFIX "最近更新："
#!define STR_DESC_CONTACT_INFO "企鹅聊天群：445152554"
#!define STR_DESC_ORIGINAL_CREDIT "原作［OW2 PASTION ESCAPE］"

#!define STR_LICENSE_TITLE "声明：本模式代码基于 Apache-2.0 发布，并附加非商用限制"
#!define STR_LICENSE_PERMIT "在保留原作者署名与原模式代码来源说明的前提下，你可基于本模式及其代码进行非商用二次创作与发布"

# 设置分类
#!define STR_SETTING_CAT_GAME "1. 游戏"

# 设置项名称
#!define STR_SETTING_REBOOT_TIME "自动重开时间间隔（小时）"
#!define STR_SETTING_DEBUG "Debug 模式"
#!define STR_SETTING_BASTION_TARGET "AI 堡垒瞄准规则"
#!define STR_SETTING_DIFFICULTY "难度"
#!define STR_SETTING_BASTION_GRENADE "AI 堡垒使用榴弹（忽略难度）"
#!define STR_SETTING_CLASSIC_MAP_VARIANT "经典版地图"

# 枚举选项 (数组格式)
# 不定义整个数组，而是定义单个选项
#!define STR_OPT_TARGET_0 "自动"
#!define STR_OPT_TARGET_1 "近距离优先"
#!define STR_OPT_TARGET_2 "低生命值优先"
#!define STR_ENUM_TARGET_OPTIONS ["自动", "近距离优先", "低生命值优先"]

#!define STR_OPT_DIFF_0 "简单"
#!define STR_OPT_DIFF_1 "一般"
#!define STR_OPT_DIFF_2 "困难"
#!define STR_OPT_DIFF_3 "专家"
#!define STR_OPT_DIFF_4 "传奇"
#!define STR_OPT_DIFF_5 "地狱：无法跳过英雄"
# ... 以此类推

#!define STR_ENUM_DIFFICULTY_OPTIONS ["简单", "一般", "困难", "专家", "传奇", "地狱：无法跳过英雄"]
#!define STR_OPT_CLASSIC_MAP_VARIANT_0 "关闭"
#!define STR_OPT_CLASSIC_MAP_VARIANT_1 "皇家赛道"
#!define STR_OPT_CLASSIC_MAP_VARIANT_2 "巴黎"
#!define STR_OPT_CLASSIC_MAP_VARIANT_3 "花村"
#!define STR_ENUM_CLASSIC_MAP_VARIANT_OPTIONS ["关闭", "皇家赛道", "巴黎", "花村"]

# ------------------------------------------------
# 全局事件 (Global Events)
# ------------------------------------------------
#!define STR_EVT_GLOBAL_0_TITLE "势不可挡"
#!define STR_EVT_GLOBAL_0_DESC "堡垒获得控制免疫"
#!define STR_EVT_GLOBAL_1_TITLE "超算进化"
#!define STR_EVT_GLOBAL_1_DESC "堡垒发射榴弹会附带1.5秒的控制特效"
#!define STR_EVT_GLOBAL_2_TITLE "任务：生存"
#!define STR_EVT_GLOBAL_2_DESC "持续期间内玩家团队总阵亡次数不超过10次"
#!define STR_EVT_GLOBAL_3_TITLE "任务：占领"
#!define STR_EVT_GLOBAL_3_DESC "倒计时结束时目标点范围内有4名玩家"
#!define STR_EVT_GLOBAL_4_TITLE "任务：竞速"
#!define STR_EVT_GLOBAL_4_DESC "倒计时结束时有 50% 以上的玩家挑战进度过半"

# ------------------------------------------------
# 增益事件 (Buff Events)
# ------------------------------------------------
#!define STR_EVT_BUFF_0_TITLE "奥利维娅的礼物"
#!define STR_EVT_BUFF_0_DESC "你好"
#!define STR_EVT_BUFF_1_TITLE "疾风祝福"
#!define STR_EVT_BUFF_1_DESC "移动速度提高{0}%"
#!define STR_EVT_BUFF_2_TITLE "任务：钢铁防线"
#!define STR_EVT_BUFF_2_DESC "用屏障抵挡 {0}+{1}×堡垒数 点伤害，\n奖励：本局永久获得 {2} 点护甲"
#!define STR_EVT_BUFF_4_TITLE "生命源泉"
#!define STR_EVT_BUFF_4_DESC "获得{0}%最大生命值的临时生命值，\n每秒恢复{1}%最大生命值"
#!define STR_EVT_BUFF_5_TITLE "黑粉来袭"
#!define STR_EVT_BUFF_5_DESC "被堡垒锁定时，\n获得{0}+{1}%临时生命值与{2}%移速加成"
#!define STR_EVT_BUFF_6_TITLE "足力健"
#!define STR_EVT_BUFF_6_DESC "持续移动获得{0}%\n可叠加的移动速度"
#!define STR_EVT_BUFF_7_TITLE "血肉再生"
#!define STR_EVT_BUFF_7_DESC "获得{0}+{1}%最大生命值的临时生命值，\n每{2}秒自动刷新"
#!define STR_EVT_BUFF_8_TITLE "心之钢"
#!define STR_EVT_BUFF_8_DESC "立即获得{0}层心之钢，\n每层永久提供{1}%最大生命值"
#!define STR_EVT_BUFF_9_TITLE "死亡延迟"
#!define STR_EVT_BUFF_9_DESC "受到致命伤害时，\n该伤害将被延迟到事件结束后"
#!define STR_EVT_BUFF_11_TITLE "↑↑↓↓←→←→BABA"
#!define STR_EVT_BUFF_11_DESC "阵亡后在阵亡地点复活"
#!define STR_EVT_BUFF_13_TITLE "向我靠拢"
#!define STR_EVT_BUFF_13_DESC "你和你附近的队友\n每{0}秒获得{1}秒无敌"
#!define STR_EVT_BUFF_14_TITLE "胜利意志"
#!define STR_EVT_BUFF_14_DESC "生命值低于{0}%触发，\n获得{1}秒无敌并清除负面状态"
#!define STR_EVT_BUFF_15_TITLE "任务：菲迪皮德斯之力"
#!define STR_EVT_BUFF_15_DESC "持续移动{0}秒后\n永久获得{1}%移速加成"
#!define STR_EVT_BUFF_16_TITLE "心之钢 Pro"
#!define STR_EVT_BUFF_16_DESC "获得{0}层心之钢，\n基于层数临时提升最大生命值，\n数值为心之钢层数×{1}"
#!define STR_EVT_BUFF_18_TITLE "我按Q辣"
#!define STR_EVT_BUFF_18_DESC "每秒自动获得终极技能充能，\n终极技能持续期间获得{0}%伤害减免"

# ------------------------------------------------
# 减益事件 (Debuff Events)
# ------------------------------------------------
#!define STR_EVT_DEBUFF_0_TITLE "重力异常"
#!define STR_EVT_DEBUFF_0_DESC "随机失重、重力减轻、\n重力加重或无法跳跃"
#!define STR_EVT_DEBUFF_1_TITLE "电磁脉冲"
#!define STR_EVT_DEBUFF_1_DESC "被侵入，无法使用技能"
#!define STR_EVT_DEBUFF_2_TITLE "献祭"
#!define STR_EVT_DEBUFF_2_DESC "队友使用技能时，\n消耗你 {0}% 最大生命值"
#!define STR_EVT_DEBUFF_3_TITLE "易损"
#!define STR_EVT_DEBUFF_3_DESC "受到的所有伤害提高{0}%"
#!define STR_EVT_DEBUFF_4_TITLE "限速40"
#!define STR_EVT_DEBUFF_4_DESC "移动时每秒损失\n{0}+{1}%最大生命值"
#!define STR_EVT_DEBUFF_5_TITLE "引力异常"
#!define STR_EVT_DEBUFF_5_DESC "被持续性拉向最近的堡垒，\n移动速度降低{0}%"
#!define STR_EVT_DEBUFF_6_TITLE "骨质疏松"
#!define STR_EVT_DEBUFF_6_DESC "移动速度随时间降低，\n最多{0}%"
#!define STR_EVT_DEBUFF_7_TITLE "电磁脉冲 ProMax"
#!define STR_EVT_DEBUFF_7_DESC "被侵入，\n并扩散至{0}米以内的队友"
#!define STR_EVT_DEBUFF_8_TITLE "能量泄漏"
#!define STR_EVT_DEBUFF_8_DESC "使用技能会消耗{0}%生命值"
#!define STR_EVT_DEBUFF_9_TITLE "有难同当"
#!define STR_EVT_DEBUFF_9_DESC "受到的{0}%伤害\n扩散给全体友方"
#!define STR_EVT_DEBUFF_10_TITLE "狂欢盛宴"
#!define STR_EVT_DEBUFF_10_DESC "当你在盛宴期间内阵亡，\n堡垒将进入{0}秒狂暴状态"
#!define STR_EVT_DEBUFF_11_TITLE "归于大地"
#!define STR_EVT_DEBUFF_11_DESC "{0}秒后所有存活的友方\n将被击倒{1}秒"
#!define STR_EVT_DEBUFF_13_TITLE "减半"
#!define STR_EVT_DEBUFF_13_DESC "每{0}秒损失{1}%生命值，\n当生命值低于{2}%时立即阵亡"
#!define STR_EVT_DEBUFF_14_TITLE "舍己为人"
#!define STR_EVT_DEBUFF_14_DESC "基于玩家数量损失心之钢层数，\n每名玩家损失{0}层，\n由其他玩家均分"

# ------------------------------------------------
# 机制事件 (Mech Events)
# ------------------------------------------------
#!define STR_EVT_MECH_0_TITLE "极限挑战"
#!define STR_EVT_MECH_0_DESC "获得{0}%伤害减免，\n生命值被锁定在{1}%，获得禁疗"
#!define STR_EVT_MECH_1_TITLE "赌徒"
#!define STR_EVT_MECH_1_DESC "长按{0}触发，\n{1}%概率获得{2}层心之钢，\n{3}%概率损失{4}层心之钢"
#!define STR_EVT_MECH_3_TITLE "悄悄滴进村"
#!define STR_EVT_MECH_3_DESC "下蹲时进入隐身状态，\n移动时每秒损失{0}%最大生命值，\n获得{1}%移速加成"
#!define STR_EVT_MECH_4_TITLE "刹车失灵"
#!define STR_EVT_MECH_4_DESC "不受控的向前移动，\n移动速度会逐渐提高至{0}%"
#!define STR_EVT_MECH_5_TITLE "屁动力"
#!define STR_EVT_MECH_5_DESC "长按{0}朝你的前方飞行，\n飞行时获得{1}%伤害减免"
#!define STR_EVT_MECH_6_TITLE "赌徒：竞速挑战"
#!define STR_EVT_MECH_6_DESC "长按{0}消耗{1}层心之钢，\n{2}%概率永久获得/损失{3}%移速加成，\n{4}%概率永久获得/损失{5}%移速加成"

# ------------------------------------------------
# 随机事件包 4：增益 (Buff Events Pack 4)
# ------------------------------------------------
#!define STR_EVT_BUFF_19_TITLE "相位猛冲"
#!define STR_EVT_BUFF_19_DESC "位移技能获得{0}%+{1}%×\n本局触发次数的移速加成"
#!define STR_EVT_BUFF_20_TITLE "保镖"
#!define STR_EVT_BUFF_20_DESC "位移技能为最近友方提供护甲"
#!define STR_EVT_BUFF_21_TITLE "任务：殉道者"
# {0}=堡垒数量
#!define STR_EVT_BUFF_21_DESC "被不同的堡垒击杀，\n奖励：{0}% 永久伤害减免"
#!define STR_EVT_BUFF_24_TITLE "F5"
#!define STR_EVT_BUFF_24_DESC "随机一个技能的冷却时间为0"
#!define STR_EVT_BUFF_25_TITLE "治疗光塔 ProMax"
#!define STR_EVT_BUFF_25_DESC "无视距离，每秒为全队提供\n{0}+{1}%最大生命值的治疗"
#!define STR_EVT_BUFF_29_TITLE "魔术大师"
#!define STR_EVT_BUFF_29_DESC "使用表情时进入隐身状态，\n并获得{0}%移速加成"
#!define STR_EVT_BUFF_30_TITLE "天降神兵"
#!define STR_EVT_BUFF_30_DESC "长按{0}传送至\n生命值最低的友方身边，\n为其恢复{1}+{2}%最大生命值，\n冷却{3}秒"
#!define STR_EVT_BUFF_31_TITLE "任务：钢化你心"
#!define STR_EVT_BUFF_31_DESC "使用{0}个英雄通过终点，\n奖励：后续心之钢层数获取×{1}，\n每层最大生命值永久由 {2}% 提升至 {3}%"
#!define STR_EVT_BUFF_32_TITLE "任务：战地医生"
#!define STR_EVT_BUFF_32_DESC "累计治疗 {0}+{1}×玩家数 点生命值，\n奖励：永久获得 {2}% 治疗强度"
#!define STR_EVT_BUFF_34_TITLE "任务：有福同享"
#!define STR_EVT_BUFF_34_DESC "长按{0}与最近的队友绑定，\n时限内双双通过终点，\n奖励：双方各获得 \n{1}+{2}×堡垒数 层心之钢"

# ------------------------------------------------
# 随机事件包 4：减益 (Debuff Events Pack 4)
# ------------------------------------------------
#!define STR_EVT_DEBUFF_15_TITLE "保持距离"
#!define STR_EVT_DEBUFF_15_DESC "距离队友越近受到伤害越高"
#!define STR_EVT_DEBUFF_20_TITLE "登月火箭"
#!define STR_EVT_DEBUFF_20_DESC "被随机射向天空，\n在空中无法控制方向"

# ------------------------------------------------
# 随机事件包 5：减益 (Debuff Events Pack 5)
# ------------------------------------------------
#!define STR_EVT_DEBUFF_21_TITLE "阿德勒斯布鲁恩的冤魂"
#!define STR_EVT_DEBUFF_21_DESC "获得诅咒，\n每秒转移{0}% ×友方击杀数的\n生命值给其他友方，\n阵亡则损失{1}%治疗强度\n由其他友方均分"
#!define STR_EVT_DEBUFF_22_TITLE "缺德导航"
#!define STR_EVT_DEBUFF_22_DESC "每{0}秒\n随机朝一个方向高速弹射"
#!define STR_EVT_DEBUFF_23_TITLE "超重背包"
#!define STR_EVT_DEBUFF_23_DESC "每有{0}点生命值，\n使受到的伤害提高{1}%"
#!define STR_EVT_DEBUFF_25_TITLE "静电力场"
#!define STR_EVT_DEBUFF_25_DESC "{0}米内存在友方时，\n双方朝相反方向弹开，\n自身击晕{1}秒"
# ------------------------------------------------
# 随机事件包 4：机制 (Mech Events Pack 4)
# ------------------------------------------------
#!define STR_EVT_MECH_7_TITLE "作弊：我要验牌"
#!define STR_EVT_MECH_7_DESC "长按{0}永久损失{1}层心之钢\n（约{2}%最大生命值），\n下个事件必为增益"
#!define STR_EVT_MECH_8_TITLE "赌徒：短期投资"
#!define STR_EVT_MECH_8_DESC "长按{0}锁定{1}个减益，\n{2}%概率获得{3}层心之钢"
#!define STR_EVT_MECH_10_TITLE "作弊：跳过"
#!define STR_EVT_MECH_10_DESC "长按{0}跳过当前英雄\n且不计入挑战进度"
#!define STR_EVT_MECH_11_TITLE "俄罗斯套娃"
#!define STR_EVT_MECH_11_DESC "阵亡{0}秒后复活，\n每次复活变小{1}%并加速{2}%"
#!define STR_EVT_MECH_12_TITLE "赌徒：长期投资"
#!define STR_EVT_MECH_12_DESC "长按{0}锁定{1}个减益，\n{2}%概率获得{3}层心之钢"
#!define STR_EVT_MECH_13_TITLE "瓦尔基里降临"
#!define STR_EVT_MECH_13_DESC "生命值提高{0}%，获得禁疗，\n受到伤害获得大招充能，\n大招持续期间最多回复{1}%生命值"
#!define STR_EVT_MECH_14_TITLE "三位一体"
#!define STR_EVT_MECH_14_DESC "100HP→{0}%减伤，\n1%减伤→{1}%移速，\n每{2}秒获得1层心之钢"
#!define STR_EVT_MECH_17_TITLE "赌徒：梭哈艺术"
#!define STR_EVT_MECH_17_DESC "按下{0}以{1}%心之钢层数为赌注，\n{2}%概率获得赌注×{3}层数"
#!define STR_EVT_MECH_18_TITLE "吸血鬼"
#!define STR_EVT_MECH_18_DESC "每秒吸取队友{0}+{1}%最大生命值，\n每击杀一名队友\n永久获得{2}%治疗强度"
#!define STR_EVT_MECH_19_TITLE "窃贼"
#!define STR_EVT_MECH_19_DESC "长按{0}：\n窃取一名友方的下一个增益"
#!define STR_EVT_MECH_20_TITLE "赌徒：孤注一掷"
#!define STR_EVT_MECH_20_DESC "长按{0}触发，\n{1}%概率使所有友方恢复\n{2}%最大生命值，\n并在{4}秒内每秒回复\n{5}%最大生命值，\n{3}%概率使所有玩家生命值降至1"
#!define STR_EVT_MECH_22_TITLE "作弊：暗箱操作"
#!define STR_EVT_MECH_22_DESC "长按{0}永久损失{1}层心之钢\n（约{2}%最大生命值），\n下个事件必为机制"
#!define STR_EVT_MECH_23_TITLE "镜像反转"
#!define STR_EVT_MECH_23_DESC "长按{0}永久反转当前的属性：\n减伤/移速/治疗强度/心之钢"
#!define STR_EVT_MECH_24_TITLE "赌徒：赢家通吃"
#!define STR_EVT_MECH_24_DESC "长按{0}消耗{1}%心之钢层数，\n{2}%概率清空奖池\n并获得其中所有心之钢层数"
#!define STR_EVT_MECH_25_TITLE "先知"
#!define STR_EVT_MECH_25_DESC "可以看到其他玩家的下一个事件"
#!define STR_EVT_MECH_28_TITLE "变形大师"
#!define STR_EVT_MECH_28_DESC "长按{0}：主动选择形态\n巨大膨胀：获得 {2}% 额外生命值，\n{3}% 伤害减免\n迷你形态：最大生命值 -{5}%，\n{6}% 移动速度"


# 事件类别
#!define STR_CAT_BUFF "增益"
#!define STR_CAT_DEBUFF "减益"
#!define STR_CAT_MECH "机制"

# ------------------------------------------------
# 游戏内提示信息 (In-game Notifications)
# ------------------------------------------------
# 原文："{0} 触发事件：{1}（{2}）"
# {0}=图标, {1}=事件名, {2}=持续时间
#!define STR_MSG_EVENT_TRIGGER "  {0}  触发事件：{1}（{2}）"
# 自选事件被队友先选走
#!define STR_MSG_EVENT_PICK_TAKEN "  {0}  该事件已被队友选中，已重新生成选项"

# 原文："{0}秒"
# {0}=秒数
#!define STR_MSG_DURATION_SEC "{0}秒"

# 原文："一次性"
#!define STR_MSG_DURATION_INSTANT "一次性"

# 原文："{0} 事件效果：{1}"
# {0}=图标, {1}=事件描述
#!define STR_MSG_EVENT_EFFECT "  {0}  事件效果：{1}"
#!define STR_MSG_EVENT_ENDED "  {0} 事件已结束"
#!define STR_MSG_PROGRESS_SAVED "  你的挑战进度已保存"
#!define STR_MSG_HOST_WARNING_RESET "  如果当前游戏重开，所有人的进度数据将被清空"
#!define STR_MSG_HOST_ENDORSEMENT_HINT "  为了保证房间处于公开状态，请确保房主赞赏等级为 3 级或以上"
#!define STR_MSG_ANTI_CRASH_WORKING "  防炸房系统工作中..."

# {0}=技能图标
#!define STR_MSG_PASSIVE_HEAL_START "  {0}  脱战自动回复启动 "

#!define STR_MSG_MERCY_NEARBY "附近有 天使 等待复活..."
#!define STR_MSG_I_AM_UP "{0} 我起了！ {0}时间到了！"

# 通关公告
# {0}=玩家名, {1}=详细统计(STR_MSG_WIN_STATS), {2}=耗时字符串
#!define STR_MSG_WIN_ANNOUNCE "祝贺 {0} 以 {1} 耗时 {2} 通关!"

# 统计详情
# {0}=死亡数, {1}=跳过数
#!define STR_MSG_WIN_STATS "{0} 次阵亡 & {1} 次跳过"

# 时间单位
#!define STR_TIME_UNIT_HOUR "{0} 小时"
#!define STR_TIME_UNIT_MIN "{0} 分"
#!define STR_TIME_UNIT_SEC "{0} 秒"
#!define STR_TIME_UNIT_ZERO_SEC "0 秒"

# 结尾提示
# {0}=图标
#!define STR_MSG_WIN_HINT "  {0} 你已通关，可以加入聊天群 发送截图 获取通关称号"
# ------------------------------------------------
# 系统文本 - 重启提示
# ------------------------------------------------
#!define STR_TEXT_HOST_RESTARTING "主机开始了游戏模式.\n这将导致智械危机.\n\n                      正在重开..."

# ------------------------------------------------
# 机器人名称格式
# ------------------------------------------------
# {0}=编号 (Slot+1), {1}=击杀数
#!define STR_BOT_NAME_FORMAT "看守{0} 击杀{1}"

# ------------------------------------------------
# HUD 文本
# ------------------------------------------------
#!define STR_HUD_NEXT_HERO "下一个英雄"
#!define STR_HUD_ESCAPED "逃脱成功"
#!define STR_HUD_UNLOCKED "{0} 已解锁！"
#!define STR_HUD_CHALLENGE_COMPLETE "挑战完成"
#!define STR_HUD_ACHIEVEMENT_DISABLED "成就挑战已禁用 {0}"
#!define STR_HUD_RUN_DEATHS "本轮共计 {0} 次阵亡"
#!define STR_HUD_RUN_SKIPS "本轮共计 {0} 次跳过"
#!define STR_HUD_SURVIVOR "大难不死 {0} "
#!define STR_HUD_GAMBLER_KING "赌王 {0} "
#!define STR_HUD_SKIP_HINT "[秘籍] 使用终极技能跳过（{0}） "
#!define STR_HUD_WELCOME_MULTI "欢迎来到三合一大地图！你需要挑战所有小地图并到达终点！阵亡 {0} 次之后可跳过英雄"
#!define STR_HUD_WELCOME_MULTI_HARD "欢迎来到三合一大地图！你需要挑战所有小地图并到达终点！当前难度无法跳过英雄，加油吧！"
#!define STR_HUD_WELCOME_NORMAL "使用全部英雄通关，一旦你解锁了一个英雄就可以在后续的游戏中随时使用！当阵亡 {0} 次之后可跳过英雄"
#!define STR_HUD_WELCOME_NORMAL_HARD "使用全部英雄通关！当前难度无法跳过英雄，加油吧！"
#!define STR_HUD_MAP_CLASSIC_SUFFIX "{0}·经典版"
#!define STR_HUD_MAP_REVISION_DATA_INVALID "地图修订数据不可用：{0}。已停止地图初始化。"
#!define STR_HUD_FOOTER_INFO "500强交流群：445152554 | 加群给你喜欢的事件点赞 \n"
#!define STR_HUD_EVENT_GLOBAL "全局事件：{0} {1}（{2}）"
#!define STR_HUD_EVENT_DESC "{0} {1}"
#!define STR_HUD_EVENT_STATS "{0}/{1}/{2} 增益/减益/总计"
#!define STR_HUD_RANDOM_EVENTS "［随机事件］"
#!define STR_HUD_AUTO_RESTART "距自动重开 {0}"
#!define STR_HUD_SERVER_UPTIME "已运行 {0}"
#!define STR_HUD_SERVER_LOAD "  服务器负载 {0}"
#!define STR_HUD_VERSION "版本"

# ------------------------------------------------
# HUD 面板 (左列)
# ------------------------------------------------
# 英雄进度/阵亡行
# {0}=当前英雄序号, {1}=英雄总数, {2}=阵亡数, {3}=阵亡上限
#!define STR_HUD_STATS_HERO_DEATH "英雄 {0}/{1} · 阵亡 {2}/{3}"

# 事件统计
# {0}=增益, {1}=减益, {2}=总计
#!define STR_HUD_STATS_EVENT "增益 {0} · 减益 {1} · 总计 {2}"

# 事件详情格式 (HUD Text)
# {0}=名称, {1}=时间, {2}=描述
#!define STR_HUD_EVENT_TITLE "{0} {1}（{2}）"

# 自选事件 (HUD Text)
# 分类标签
#!define STR_HUD_EVENT_PICK_CAT_BUFF "增益"
#!define STR_HUD_EVENT_PICK_CAT_DEBUFF "减益"
#!define STR_HUD_EVENT_PICK_CAT_MECH "机制"
# 标题 {0}=本次掷出的分类, {1}=待选次数；提示 {0}=确认键, {1}{2}{3}=三个选项键
#!define STR_HUD_EVENT_PICK_TITLE "选择下一个事件 · {0}（待选 {1}）"
#!define STR_HUD_EVENT_PICK_HINT "按住 {0}，再按 {1} / {2} / {3} 选择"

# 玩家属性面板
# {0}=心之钢层数, {1}=永久移速加成, {2}=永久减伤, {3}=治疗强度
#!define STR_HUD_ATTR_PANEL "心之钢 {0} · 移速 {1} · 减伤 {2} · 治疗 {3}%"

# ------------------------------------------------
# 通关结算卡 (顶部中央, 仅本人, 限时)
# ------------------------------------------------
# {0}=耗时 HH:MM:SS
#!define STR_HUD_CARD_TITLE "挑战完成 · {0}"
# {0}=玩家名, {1}=通关代码
#!define STR_HUD_CARD_PLAYER "玩家 {0} · 通关代码 {1}"
# {0}=地图(含经典版标记), {1}=难度, {2}=版本
#!define STR_HUD_CARD_MAP "{0} · {1} · v{2}"
# {0}=阵亡数, {1}=跳过数
#!define STR_HUD_CARD_STATS "阵亡 {0} · 跳过 {1}"
# {0}=本局已获称号(· 分隔) 或 —
#!define STR_HUD_CARD_TITLES "称号 {0}"
# {0}=剩余秒数
#!define STR_HUD_CARD_COUNTDOWN "剩余 {0} 秒"


# ------------------------------------------------
# World Text (In-World)
# ------------------------------------------------
#!define STR_WORLD_THIRD_PERSON "      按{0}切换第三人称视角\n                    {1}"
#!define STR_WORLD_RESET_PROGRESS "重置进度\n                {0}"
#!define STR_WORLD_SPRINGBOARD "      按{0}向上弹射\n                    {1}"

# ------------------------------------------------
# Hero Specific HUD Text
# ------------------------------------------------
# D.Va
#!define STR_DVA_DISTANCE_GOAL "目标距离:{0} m"

# Ana
# {0}=Skill Icon, {1}=Cooldown Seconds (30)
#!define STR_ANA_SLEEP_LIMIT_HINT "{0} 麻醉镖限制: \n 每个堡垒每 {1} 秒只能被麻醉一次"
# {0}=Remaining Seconds
#!define STR_ANA_SLEEP_LIMIT_BAR "麻醉限制: 剩余 {0} 秒 "

# Zenyatta (Disabled rule, but good to have)
#!define STR_ZEN_KICK_HINT "踹击地面可以向后击退 {0}\n按住跳跃可以悬浮 {1}"

# ------------------------------------------------
# 游戏机制 - 进度与跳过
# ------------------------------------------------
#!define STR_MSG_SKIP_AVAILABLE "可跳过当前英雄"
#!define STR_MSG_HOLD_RELOAD_RESET "长按装填键重置"
#!define STR_MSG_RESETTING_PROGRESS "  正在重置进度..."
#!define STR_MSG_PLAYER_RESET_PROGRESS "  {0} 重置了进度"

# ------------------------------------------------
# 菜单标题
# ------------------------------------------------
#!define STR_MENU_TITLE_DEV "开发者模式"
#!define STR_MENU_TITLE_INGAME "游戏内面板（{0}+{1}）"
#!define STR_MENU_TITLE_DEV_PANEL "开发者面板"
#!define STR_MENU_TITLE_WEIGHT_MANAGE "事件权重管理"

# ------------------------------------------------
# 菜单状态显示
# ------------------------------------------------
#!define STR_MENU_STATE_ON "O"
#!define STR_MENU_STATE_OFF "X"
#!define STR_MENU_STATE_NULL "空"
#!define STR_MENU_TARGET_PLAYER "{0}（{1}）"

# ------------------------------------------------
# 菜单选项 (Page 1 - General/Host)
# ------------------------------------------------
# {0}=Button, {1}=Next Line
#!define STR_MENU_OPT_RESTART_EXTEND "{0}    自动重开：延长5分钟    \n{1}"
#!define STR_MENU_OPT_RESTART_REDUCE "{0}    自动重开：缩短5分钟    \n{1}"
#!define STR_MENU_OPT_TITLE_PREV "{0}    上一个称号    \n{1}"
#!define STR_MENU_OPT_TITLE_NEXT "{0}    下一个称号    \n{1}"
#!define STR_MENU_OPT_DIFF_INC "{0}    增加难度    \n{1}"
#!define STR_MENU_OPT_DIFF_DEC "{0}    降低难度    \n{1}"
#!define STR_MAP_CIRCUIT_ROYAL "皇家赛道"
#!define STR_MAP_PARIS "巴黎"
# {0}=Button, {1}=State, {2}=Next Line
#!define STR_MENU_OPT_THIRD_PERSON "{0}    第三人称视角    {1}\n{2}"
#!define STR_MENU_OPT_SETTLEMENT_CARD "{0}    长按显示结算卡    \n{1}"
#!define STR_MENU_OPT_MARK_PLAYER "{0}    标记玩家    {1}\n{2}"
#!define STR_MENU_OPT_UNMARK_BLOCK "{0}    移除标记玩家并临时拉黑    \n{1}"
#!define STR_MENU_OPT_NEXT_PAGE "{0}    下一页    "

# ------------------------------------------------
# 菜单选项 (Page 2 - Dev Control)
# ------------------------------------------------
#!define STR_MENU_OPT_UNLOCK_ALL "{0}    解锁全英雄    {1}\n{2}"
#!define STR_MENU_OPT_RESTART_NOW "{0}    立即重开    \n{1}"
#!define STR_MENU_OPT_UNMARK_PLAYER "{0}    移除标记玩家    \n{1}"
#!define STR_MENU_OPT_TP_TO_TARGET "{0}    传送到标记玩家    \n{1}"
#!define STR_MENU_OPT_DMG_REDUCE "{0}    受到伤害降低    {1}\n{2}"
#!define STR_MENU_OPT_INVINCIBLE "{0}    无敌    {1}\n{2}"

# ------------------------------------------------
# 菜单选项 (Page 3 - Dev Develop)
# ------------------------------------------------
#!define STR_MENU_OPT_AIR_WALK "{0}    浮空    {1}\n{2}"
#!define STR_MENU_OPT_NOCLIP "{0}    穿墙    {1}\n{2}"
#!define STR_MENU_OPT_SELECT_INDEX "{0}    选择目标点索引    {1}\n{2}"
#!define STR_MENU_OPT_TP_TO_INDEX "{0}    传送到目标点    \n{1}"
#!define STR_MENU_OPT_HERO_PAGE_TITLE "英雄选择/切换"
#!define STR_MENU_OPT_HERO_NEXT "{0}    选择英雄：{1}    \n{2}"
#!define STR_MENU_OPT_HERO_PREV "{0}    上一个英雄：{1}    \n{2}"
#!define STR_MENU_OPT_HERO_APPLY "{0}    应用切换（重生室）    \n{1}"

# ------------------------------------------------
# Host/Dev Administration Messages
# ------------------------------------------------
# {0}=Icon
#!define STR_MSG_ADMIN_NO_TARGET "  {0}  没有可标记的玩家"

# {0}=Icon, {1}=Player Name, {2}=Hero
#!define STR_MSG_ADMIN_MARKED "  {0}  房主操作： 已标记 {1}（{2}）"

# {0}=Icon, {1}=Button, {2}=Player Name
#!define STR_MSG_ADMIN_HOLD_TO_KICK "  {0}  房主操作： 长按 {1} 移除 {2}"

# {0}=Icon, {1}=Player Name
#!define STR_MSG_ADMIN_KICK_WARNING "  {0}  房主操作： 即将移除玩家 {1}"

# {0}=Icon, {1}=Player Name
#!define STR_MSG_ADMIN_KICK_SUCCESS "  {0}  房主操作： 已移除玩家 {1}"

#!define STR_MSG_ADMIN_BLACKLIST_SUCCESS "  {0}  {1} 已被拉入临时黑名单"

# ------------------------------------------------
# 自动重开倒计时
# ------------------------------------------------
#!define STR_MSG_AUTO_RESTART_1MIN "游戏将在 1 分钟后自动重开"
#!define STR_EVT_BUFF_38_TITLE "命运序曲"
#!define STR_EVT_BUFF_38_DESC "受到伤害抵消 {0} 点伤害"
#!define STR_EVT_BUFF_39_TITLE "命运变奏曲"
#!define STR_EVT_BUFF_39_DESC "受到伤害后获得 {0}% 移速加成，\n在 {1} 秒持续衰减"
#!define STR_EVT_BUFF_40_TITLE "命运协奏曲"
#!define STR_EVT_BUFF_40_DESC "从友方的治疗中获得 \n{0}% 额外治疗效果"
#!define STR_EVT_DEBUFF_26_TITLE "命运赋格曲"
#!define STR_EVT_DEBUFF_26_DESC "受到伤害的 {0} 秒后，\n再次受到该伤害 {1}% 的额外伤害"
#!define STR_EVT_MECH_27_TITLE "命运狂想曲"
#!define STR_EVT_MECH_27_DESC "基于已损失生命值百分比\n获得对应的伤害减免"
#!define STR_EVT_MECH_26_TITLE "作弊：循环往复"
#!define STR_EVT_MECH_26_DESC "长按{0}消耗{1}层心之钢\n（约{2}%最大生命值）\n下一个事件将为最近一次可循环的事件"

# ------------------------------------------------
# 地图编辑器
# ------------------------------------------------
#!define STR_EDITOR_MODE_NAME "躲避堡垒3 地图编辑器"
#!define STR_EDITOR_DESC "在游戏内踩点、放置堡垒并试跑路线\n从 Inspector 复制变量，粘贴到 owbastion.com 的地图编辑器"
#!define STR_EDITOR_TOOL_BASTION "堡垒"
#!define STR_EDITOR_TOOL_RESET "重置点"
#!define STR_EDITOR_TOOL_END "终点"
#!define STR_EDITOR_TOOL_THIRD_PERSON "第三人称点"
#!define STR_EDITOR_TOOL_CREDITS "结算点"
#!define STR_EDITOR_HUD_NONE "无"
#!define STR_EDITOR_HUD_EDIT_TITLE "地图编辑 · 编辑模式"
# {0}=工具, {1}=堡垒数量, {2}=选中
#!define STR_EDITOR_HUD_EDIT_STATE "工具 {0} · 堡垒 {1} 个 · 选中 {2}"
# {0}=主要攻击, {1}=次要攻击, {2}=近战
#!define STR_EDITOR_HUD_EDIT_KEYS_PLACE "{0} 放置/移动  {1} 选中/取消  {2} 删除"
# {0}=技能 1, {1}=技能 2, {2}=终极技能
#!define STR_EDITOR_HUD_EDIT_KEYS_TOOL "{0}/{1} 切换工具  {2} 传送到选中点"
# {0}=跳跃, {1}=蹲下, {2}=装填
#!define STR_EDITOR_HUD_EDIT_KEYS_MOVE "{0}/{1} 上升/下降  {2} 试跑"
#!define STR_EDITOR_HUD_TRIAL_TITLE "地图编辑 · 试跑模式"
# {0}=用时
#!define STR_EDITOR_HUD_TRIAL_TIME "用时 {0}"
# {0}=互动, {1}=近战
#!define STR_EDITOR_HUD_TRIAL_HINT "{0}+{1} 打开面板"
# {0}=用时
#!define STR_EDITOR_MSG_FINISH "到达终点 · 用时 {0}"
# {0}=互动, {1}=近战
#!define STR_EDITOR_PANEL_TITLE "试跑面板（{0}+{1} 关闭）"
# {0}=主要攻击, {1}=开/关
#!define STR_EDITOR_PANEL_AUTO "{0}    自动事件    {1}"
# {0}=技能 1, {1}=分类
#!define STR_EDITOR_PANEL_CATEGORY "{0}    事件分类    {1}"
# {0}=技能 2, {1}=事件
#!define STR_EDITOR_PANEL_EVENT "{0}    选择事件    {1}"
# {0}=终极技能, {1}=次要攻击
#!define STR_EDITOR_PANEL_TRIGGER "{0}    触发事件    {1}    结束事件"
# {0}=终极技能
#!define STR_EDITOR_PANEL_EXTEND "{0}    延长 30 秒"
# {0}=技能 1
#!define STR_EDITOR_PANEL_EXTEND_INFINITE "{0}    延长至无限"
# {0}=终极技能
#!define STR_EDITOR_PANEL_BACK "{0}    返回编辑模式"
# {0}=主要攻击, {1}=模式
#!define STR_EDITOR_PANEL_FIRE "{0}    堡垒开火    {1}"
#!define STR_EDITOR_FIRE_MODE_FIRE "开火"
#!define STR_EDITOR_FIRE_MODE_AIM "仅瞄准"
#!define STR_EDITOR_FIRE_MODE_OFF "关闭"
#!define STR_EDITOR_MSG_NO_GROUND "下方 50 米内没有地面，未放置"
#!define STR_EVT_MECH_29_TITLE "赌徒：21点"
#!define STR_EVT_MECH_29_DESC "长按{0}投入{1}%心之钢开局，\n每手全部投入；\n长按{0}要牌，长按{2}结算，\n点数高于对手则心之钢变为2.5倍"
#!define STR_EVT_MECH_29_HUD_PLAY "我方 {0} ?    对手 {1} ?    投入 {2}\n{3} 要牌    {4} 结算"
#!define STR_EVT_MECH_29_MSG_RESULT "我方 {0} {1}    对手 {2} {3}，{4}，本金 {5}"
#!define STR_EVT_MECH_29_MSG_CASHOUT "结算 {0} 心之钢"
#!define STR_EVT_MECH_29_HUD_AGAIN "本金 {0}\n{1} 再来    {2} 结算"
#!define STR_EVT_MECH_29_BUYIN "{0} 投入{1}%心之钢开局"
#!define STR_EVT_MECH_29_WIN "获胜"
#!define STR_EVT_MECH_29_LOSE "失败"
#!define STR_EVT_MECH_29_PUSH "平局"


# ------------------------------------------------
# 属性叠属性 & 混沌 (Pack 6)
# ------------------------------------------------
#!define STR_EVT_BUFF_41_TITLE "属性叠属性：增益"
#!define STR_EVT_BUFF_41_DESC "随机永久获得一项属性：\n心之钢 +{0} 层 / 移速 +{1}% / \n治疗强度 +{2}% / 减伤 +{3}%"
#!define STR_EVT_DEBUFF_27_TITLE "属性叠属性：减益"
#!define STR_EVT_DEBUFF_27_DESC "随机永久失去一项属性：\n心之钢 -{0} 层 / 移速 -{1}% / \n治疗强度 -{2}% / 减伤 -{3}%"
#!define STR_EVT_MECH_30_TITLE "混沌：普通"
#!define STR_EVT_MECH_30_DESC "自选事件中有概率出现的混沌牌：\n立即随机触发一个普通事件"
#!define STR_EVT_MECH_31_TITLE "混沌：质变"
#!define STR_EVT_MECH_31_DESC "自选事件中有概率出现的混沌牌：\n立即随机触发一个稀有事件"
#!define STR_EVT_MECH_32_TITLE "混沌：金色传说"
#!define STR_EVT_MECH_32_DESC "自选事件中有概率出现的混沌牌：\n立即随机触发一个\n传说（SSR）事件"
#!define STR_EVT_MECH_33_TITLE "潘多拉的魔盒"
#!define STR_EVT_MECH_33_DESC "随机改变你的永久属性：\n心之钢、减伤、移速以及治疗强度\n（折算点数后重新分配，总量守恒）"
#!define STR_EVT_MECH_34_TITLE "属性叠属性：机制"
#!define STR_EVT_MECH_34_DESC "随机选择两项不同的永久属性：\n一项提升、一项降低\n（心之钢 ±{0} 层 / 移速 ±{1}% / \n治疗强度 ±{2}% / 减伤 ±{3}%）"

# 混沌牌揭晓 / 永久属性提示 / 潘多拉的魔盒
#!define STR_MSG_CHAOS_REVEAL "  {0}  已质变：{1}"
#!define STR_MSG_ATTR_HEART_STEEL "  {0}  永久属性：心之钢 {1}{2} 层（当前 {3} 层）"
#!define STR_MSG_ATTR_SPEED "  {0}  永久属性：移动速度 {1}{2}%（当前 {3}%）"
#!define STR_MSG_ATTR_HEAL "  {0}  永久属性：治疗强度 {1}{2}%（当前 {3}%）"
#!define STR_MSG_ATTR_DR "  {0}  永久属性：伤害减免 {1}{2}%（当前 {3}%）"
#!define STR_MSG_ATTR_NONE "  {0}  没有可变化的永久属性"
#!define STR_MSG_OLIVIA_GIFT_EMPTY "  {0}  奥利维娅这次没有留下礼物"
#!define STR_MSG_OLIVIA_GIFT_GAIN "  {0}  奥利维娅的礼物生效：获得一项永久属性"
#!define STR_MSG_PANDORA_RESULT "  {0}  已质变：心之钢 {1}→{2} · 移速 {3}%→{4}% · 减伤 {5}%→{6}% · 治疗 {7}%→{8}%"
