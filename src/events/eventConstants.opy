#!mainFile "../devMain.opy"

# ==============================================================================
# 事件效果参数配置 (Event Effect Configuration)
# ==============================================================================

# 事件系统全局参数
# 拒绝采样的统一权重上界
#!define EVT_INIT_EVENT_WEIGHT 2.5
# 最近事件去重窗口（排除最近 N 次抽到的事件）
#!define EVT_RECENT_EVENT_DEDUP_COUNT 10
# 事件交互长按判定时长（秒）
#!define EVT_INTERACT_HOLD_TIME 1
# 自选事件：事件结束后的抽取机会间隔（秒，随机区间） / 每次候选数量 / 确认长按判定时长（秒）
#!define EVT_PICK_INTERVAL_MIN 45
#!define EVT_PICK_INTERVAL_MAX 60
#!define EVT_PICK_OFFER_COUNT 3
#!define EVT_PICK_CONFIRM_HOLD_TIME 0.5
# 自选事件：先按分类抽取，再在该分类内发牌；分类抽取权重（仅有三类）
#!define EVT_PICK_CATEGORY_WEIGHT_BUFF 40
#!define EVT_PICK_CATEGORY_WEIGHT_DEBUFF 25
#!define EVT_PICK_CATEGORY_WEIGHT_MECH 35
# 自选事件：在已掷出的普通分类候选之外，独立出现一张混沌牌的概率（%，每次发牌至多一张）
#!define EVT_PICK_CHAOS_CHANCE 15

# 混沌牌：自选事件叠加牌，不进入普通自选候选（平台分类均为机制）
#!define EVT_CHAOS_CARD_EVENTS [EventId.CHAOS_COMMON, EventId.CHAOS_RARE, EventId.CHAOS_LEGENDARY, EventId.PANDORA_BOX]
# 混沌网关牌：消耗后单层兑现为一个真实结果事件，自身永不成 eventId
#!define EVT_CHAOS_GATEWAY_EVENTS [EventId.CHAOS_COMMON, EventId.CHAOS_RARE, EventId.CHAOS_LEGENDARY]
# 团队恶作剧 5 件套：保留注册，仅可经混沌结果池抽出，不进入普通自选候选
#!define EVT_CHAOS_ONLY_EVENTS [EventId.VAMPIRE, EventId.POWERLESS_SPOUSE, EventId.SHARE_THE_PAIN, EventId.STATIC_FIELD, EventId.GAMBLER_HELPFUL_SOUL]
# 混沌结果池稀有度分档（平台权重口径）：<=0.4 SSR；>0.4 且 <=0.8 SR；>0.8 普通（R+N）
#!define EVT_CHAOS_RARITY_SSR_MAX 0.4
#!define EVT_CHAOS_RARITY_SR_MAX 0.8
# 成就「不能放弃质变的理由」：地狱难度单局内「混沌：质变」连续随机到增益/机制事件次数门槛
#!define EVT_CHAOS_TRANSMUTE_CHALLENGE_STREAK 5

# 禁疗阈值：治疗修正字段（mod_heal_event / heal_recv）不高于此值时视为禁疗，禁疗优先于任何正治疗强度
#!define EVT_HEAL_BAN_THRESHOLD -100

enum EventType:
    BUFF = 0
    DEBUFF
    MECH

# 局内事件计数槽位（按内部顺序存储，不存入 savedData）
enum EventMatchCounterSlot:
    PHASE_SURGE = 0
    COUNT

# 玩家层 / 全局层 once-only 特殊事件状态槽位（按内部顺序存储，不复用 legacy event id）
enum PlayerOnceEventSlot:
    TEMPER_HEART = 0
    COUNT

enum InvincibleEffectSlot:
    DEATH_DELAY = 0
    WILL_TO_WIN
    REGROUP_CALL
    DEV_TOOL
    COUNT

#!define PLAYER_ONCE_EVENT_SLOT_COUNT PlayerOnceEventSlot.COUNT
#!define DEFAULT_INVINCIBLE_EFFECTS [null, null, null, null]
enum TemperHeartState:
    NONE = 0
    DRAWN
    COMPLETED

enum HeartSteelData:
    STACKS = 0
    GAIN_MULTIPLIER
    PERCENT_PER_STACK
    COUNT

#!define DEFAULT_PLAYER_ONCE_EVENT_STATE [TemperHeartState.NONE]
#!define DEFAULT_HEART_STEEL_DATA [0, 1, EVT_8_HP_PERCENT_PER_STACK]

# -----------------------------------------------------------------------------
# BUFF 事件（按ID排序）
# -----------------------------------------------------------------------------

# --- ID 0 ---
# Duration（秒）
#!define EVT_BUFF_0_DURATION 5
# Weight（权重）
#!define EVT_BUFF_0_WEIGHT 1.4
# 奥利维娅的礼物：触发概率（%）；命中后随机获得一项小奖励（属性叠属性公共上限与消息见 permanentAttributes.opy）
#!define EVT_OLIVIA_GIFT_CHANCE 33.33
#!define EVT_OLIVIA_GIFT_HEART_STEEL 2
#!define EVT_OLIVIA_GIFT_SPEED 1
#!define EVT_OLIVIA_GIFT_HEAL 2
#!define EVT_OLIVIA_GIFT_DR 1

# --- ID 1: 疾风祝福 ---
# Duration（秒）
#!define EVT_BUFF_1_DURATION 25
# Weight（权重）
#!define EVT_BUFF_1_WEIGHT 1
#!define EVT_1_SPEED_BOOST 50
#!define EVT_1_EFFECT Effect.SOLDIER_SPRINTING

# --- ID 2: 钢铁防线 ---
# Duration（秒）
#!define EVT_BUFF_2_DURATION 45
# Weight（权重）
#!define EVT_BUFF_2_WEIGHT 1.2
# 事件期间需抵挡的伤害（Damage Blocked 统计增量）= 基础 + 每个堡垒的增量 × 堡垒数
#!define EVT_2_BLOCK_GOAL_BASE 5000
#!define EVT_2_BLOCK_GOAL_PER_BASTION 500
# 完成奖励：本局永久护甲
#!define EVT_2_REWARD_ARMOR 100
# HUD 刷新间隔（秒）
#!define EVT_2_HUD_INTERVAL 1

# --- ID 4: 生命源泉 ---
# Duration（秒）
#!define EVT_BUFF_4_DURATION 30
# Weight（权重）
#!define EVT_BUFF_4_WEIGHT 1.2
#!define EVT_4_HEAL_INTERVAL 20
# 15% Max HP
#!define EVT_4_HEAL_PERCENT 0.15
#!define EVT_4_HEALTH_MAXHP_FACTOR 0.5
#!define EVT_4_EFFECT Effect.HEAL_TARGET_ACTIVE

# --- ID 5 ---
# Duration（秒）
#!define EVT_BUFF_5_DURATION 45
# Weight（权重）
#!define EVT_BUFF_5_WEIGHT 1.2
#!define EVT_5_HEALTH_TYPE Health.NORMAL
#!define EVT_5_BASE_HEALTH 25
#!define EVT_5_HEALTH_MAXHP_PERCENT 0.15
#!define EVT_5_SPEED_BOOST 25

# --- ID 6: 足力健 ---
# Duration（秒）
#!define EVT_BUFF_6_DURATION 45
# Weight（权重）
#!define EVT_BUFF_6_WEIGHT 1.2
#!define EVT_6_SPEED_INC_PER_SEC 3
#!define EVT_6_EFFECT Effect.SOLDIER_SPRINTING

# --- ID 7: 血肉再生 ---
# Duration（秒）
#!define EVT_BUFF_7_DURATION 90
# Weight（权重）
#!define EVT_BUFF_7_WEIGHT 1
#!define EVT_7_HEALTH_PERCENT 0.25
#!define EVT_7_BASE_HEALTH 75
#!define EVT_7_REGEN_INTERVAL 5

# --- ID 8: 心之钢 ---
# Duration（秒）
#!define EVT_BUFF_8_DURATION 120
# Weight（权重）
#!define EVT_BUFF_8_WEIGHT 1
#!define EVT_8_HP_PERCENT_PER_STACK 0.75
# 立即获得的固定心之钢层数（仍乘心之钢获取倍率）
#!define EVT_8_STACK_GAIN 10

# --- ID 9: 死亡延迟 ---
# Duration（秒）
#!define EVT_BUFF_9_DURATION 45
# Weight（权重）
#!define EVT_BUFF_9_WEIGHT 0.8
# 15% 血量触发
#!define EVT_9_TRIGGER_HP_PERCENT 0.15
# 处决伤害
#!define EVT_9_EXECUTE_DAMAGE 9999999999
# 堡垒右键处决阈值
#!define EVT_9_BASTION_EXECUTE_HP 500
#!define EVT_9_EFFECT Effect.BAPTISTE_IMMORTALITY_FIELD_PROTECTED
#!define EVT_9_SOUND Effect.BAPTISTE_IMMORTALITY_FIELD_PROTECTED_SOUND

# --- ID 11: ↑↑↓↓←→←→BABA (魂斗罗/动态存档) ---
# Duration（秒）
#!define EVT_BUFF_11_DURATION 120
# Weight（权重）
#!define EVT_BUFF_11_WEIGHT 0.6
# 死亡后复活延迟
#!define EVT_11_RESPAWN_DELAY 3
#!define EVT_11_EFFECT_SAVE Effect.SPARKLES
#!define EVT_11_EFFECT_DIE DynamicEffect.TRACER_RECALL_DISAPPEAR
#!define EVT_11_EFFECT_RESURRECT DynamicEffect.TRACER_RECALL_REAPPEAR

# --- ID 13: 向我靠拢 (无敌光环) ---
# Duration（秒）
#!define EVT_BUFF_13_DURATION 30
# Weight（权重）
#!define EVT_BUFF_13_WEIGHT 0.8
# 检测间隔 (秒)
#!define EVT_13_CHECK_INTERVAL 5

# 光环生效半径 (米)
#!define EVT_13_RADIUS 15

# 获得的无敌持续时间 (秒)
#!define EVT_13_INVINCIBLE_DURATION 2.5

# 无敌视觉特效
#!define EVT_13_EFFECT Effect.BAPTISTE_IMMORTALITY_FIELD_PROTECTED

# 变量数组索引定义
# invincible[0] = 是否激活 (bool)
# invincible[1] = 来源玩家 (Entity)
# invincible[2] = 持续时间 (Number)

# --- ID 14: 胜利意志 ---
# Duration（秒）
#!define EVT_BUFF_14_DURATION 30
# Weight（权重）
#!define EVT_BUFF_14_WEIGHT 1
# 触发阈值 (血量百分比)
#!define EVT_14_TRIGGER_HP_PERCENT 0.3

# 无敌持续时间 (秒)
#!define EVT_14_INVINCIBLE_DURATION 5

# 视觉与音效
#!define EVT_14_EFFECT Effect.BAPTISTE_IMMORTALITY_FIELD_PROTECTED
#!define EVT_14_SOUND Effect.BAPTISTE_IMMORTALITY_FIELD_PROTECTED_SOUND

# --- ID 15: 菲迪皮德斯之力 ---
# Duration（秒）
#!define EVT_BUFF_15_DURATION 45
# Weight（权重）
#!define EVT_BUFF_15_WEIGHT 0.8
#!define EVT_15_DISTANCE_GOAL 42
#!define EVT_15_DISTANCE_INC 0.5
#!define EVT_15_REWARD_SPEED 6

# --- ID 16: 心之钢 Pro ---
# Duration（秒）
#!define EVT_BUFF_16_DURATION 75
# Weight（权重）
#!define EVT_BUFF_16_WEIGHT 0.8
#!define EVT_16_HP_GAIN_FLAT 16
#!define EVT_16_HP_MULTIPLIER 2

# --- ID 18: 我按Q辣 ---
# Duration（秒）
#!define EVT_BUFF_18_DURATION 120
# Weight（权重）
#!define EVT_BUFF_18_WEIGHT 1
#!define EVT_18_ULT_CHARGE_PER_SEC 10
#!define EVT_18_DMG_REDUCTION_DURING_ULT 50

# --- ID 19: 相位猛冲 (智能检测版) ---
# Duration（秒）
#!define EVT_BUFF_19_DURATION 45
# Weight（权重）
#!define EVT_BUFF_19_WEIGHT 1.2
#!define EVT_19_SPEED_BOOST 200
#!define EVT_19_SPEED_BONUS_PER_TRIGGER 5
#!define EVT_19_DURATION 2
#!define EVT_19_EFFECT_RADIUS 200
#!define EVT_19_EFFECT Effect.SOLDIER_SPRINTING

# --- ID 20: 保镖 (Bodyguard) ---
# Duration（秒）
#!define EVT_BUFF_20_DURATION 75
# Weight（权重）
#!define EVT_BUFF_20_WEIGHT 0.8
# 搜索队友半径 (米)
#!define EVT_20_ALLY_RADIUS 12

# 护甲池数值 = round( flat + MaxHP * factor )
#!define EVT_20_HEALTH_TYPE Health.ARMOR
#!define EVT_20_ARMOR_FLAT 25
#!define EVT_20_ARMOR_MAXHP_FACTOR 0.2

# 护甲持续时间 (秒)：写入 hp_data 的到期偏移
#!define EVT_20_ARMOR_DURATION 4

# 动态特效播放半径 (米) - 仅视觉表现
#!define EVT_20_VFX_RADIUS 200

# 事件尾部等待 (秒)
#!define EVT_20_POST_WAIT 3

# --- ID 21: 任务：殉道者 ---
# Duration（秒）
#!define EVT_BUFF_21_DURATION 120
# Weight（权重）
#!define EVT_BUFF_21_WEIGHT 0.8
# 任务目标最小值
#!define EVT_21_GOAL_MIN 6

# 任务目标最大值 = max(EVT_21_GOAL_MIN, round(len(bastionPosition) * factor))
#!define EVT_21_GOAL_MAX_FACTOR 0.75

# 完成奖励：永久减伤数值（与 mod_dmg_perma 的单位保持一致）
#!define EVT_21_REWARD_DMG_PERMA -5

# waitUntil 超时时间（秒）
#!define EVT_21_WAITUNTIL_TIMEOUT 3

#!define MARTYR_GOAL_MAX max(EVT_21_GOAL_MIN, round(len(bastionPosition) * EVT_21_GOAL_MAX_FACTOR))

# --- ID 23: 鼓舞士气 ProMax ---
# Duration（秒）
#!define EVT_BUFF_23_DURATION 60
# Weight（权重）
#!define EVT_BUFF_23_WEIGHT 0.4
#!define EVT_23_HEAL_RADIUS 5
#!define EVT_23_HOT_DURATION 1
#!define EVT_23_HOT_FLAT 75
#!define EVT_23_HOT_MAXHP_FACTOR 0.5
#!define EVT_23_TICK_INTERVAL 1

# --- ID 24: F5 (循环刷新) ---
# Duration（秒）
#!define EVT_BUFF_24_DURATION 45
# Weight（权重）
#!define EVT_BUFF_24_WEIGHT 1

# --- ID 25: 治疗光塔 ProMax (全图奶) ---
# Duration（秒）
#!define EVT_BUFF_25_DURATION 90
# Weight（权重）
#!define EVT_BUFF_25_WEIGHT 0.25
#!define EVT_25_HOT_DURATION 2
#!define EVT_25_HEAL_FLAT 50
#!define EVT_25_HEAL_MAXHP_FACTOR 0.75

# --- ID 29: 魔术大师 ---
# Duration（秒）
#!define EVT_BUFF_29_DURATION 45
# Weight（权重）
#!define EVT_BUFF_29_WEIGHT 1
#!define EVT_29_SPEED_BOOST 60

# --- ID 30: 天降神兵 ---
#!define EVT_BUFF_30_DURATION 60
#!define EVT_BUFF_30_WEIGHT 1
#!define EVT_30_COOLDOWN 5
#!define EVT_30_HEAL_FLAT 50
#!define EVT_30_HEAL_MAXHP_FACTOR 0.6

# --- ID 31: 钢化你心 ---
# Duration（秒）
#!define EVT_BUFF_31_DURATION 180
# Weight（权重）
#!define EVT_BUFF_31_WEIGHT 0.4
# 需通过终点推进的英雄数目标（普通模式）
#!define EVT_31_HERO_GOAL 3
# 需通过终点推进的英雄数目标（三合一模式）
#!define EVT_31_HERO_GOAL_MULTI 2
# 后续心之钢层数获取倍率
#!define EVT_31_STACK_MULTIPLIER 1.5
# 每层最大生命值百分比永久提升量（0.75% -> 1%，即 +0.25）
#!define EVT_31_PERCENT_PER_STACK_BONUS 0.25

# --- ID 32: 战地医生 ---
#!define EVT_BUFF_32_DURATION 120
#!define EVT_BUFF_32_WEIGHT 0.8
#!define EVT_32_HEAL_BASE 2500
#!define EVT_32_HEAL_PER_PLAYER 500
#!define EVT_32_REWARD_HEAL_PERMA 100
#!define EVT_32_HUD_INTERVAL 5

# --- ID 34: 有福同享 ---
#!define EVT_BUFF_34_DURATION 120
#!define EVT_BUFF_34_WEIGHT 0.4
# 任务完成时双方各获得的心之钢层数：基础 + 当前地图堡垒数量 × 每堡垒层数
#!define EVT_34_REWARD_BASE 6
#!define EVT_34_REWARD_PER_BASTION 2
# 绑定判定半径（米）：该范围内最近的友方按住互动即完成绑定
#!define EVT_34_BIND_RADIUS 5

#!define EVT_BUFF_35_DURATION 5
#!define EVT_BUFF_35_WEIGHT 0.6
#!define EVT_35_DMG_TAKEN_DELTA 10
#!define EVT_35_SPEED_DELTA 20
#!define EVT_35_HP_LAYER 6

# --- ID 38: 命运序曲 ---
# Duration（秒）
#!define EVT_BUFF_38_DURATION 45
# Weight（权重）
#!define EVT_BUFF_38_WEIGHT 0.8
# 每次受到伤害时抵消的伤害量
#!define EVT_38_ABSORB 25

# --- ID 39: 命运变奏曲 ---
# Duration（秒）
#!define EVT_BUFF_39_DURATION 45
# Weight（权重）
#!define EVT_BUFF_39_WEIGHT 0.8
# 受伤后的初始移速加成（%），在衰减时间内线性衰减至 0
#!define EVT_39_SPEED_BOOST 300
#!define EVT_39_DECAY_SECONDS 3
# 衰减刷新间隔（秒）
#!define EVT_39_DECAY_STEP 0.1

# --- ID 40: 命运协奏曲 ---
# Duration（秒）
#!define EVT_BUFF_40_DURATION 60
# Weight（权重）
#!define EVT_BUFF_40_WEIGHT 0.8
# 来自其他友方的治疗额外增加的百分比
#!define EVT_40_HEAL_BONUS 300

# -----------------------------------------------------------------------------
# DEBUFF 事件（按ID排序）
# -----------------------------------------------------------------------------

# --- ID 0 (Debuff): 重力异常 ---
# Duration（秒）
#!define EVT_DEBUFF_0_DURATION 20
# Weight（权重）
#!define EVT_DEBUFF_0_WEIGHT 1.2
# 效果类型：每次事件仅抽取一次，持续期间不变。
# 从 1 开始编号，因为 eventMission 用 0 作为"未开始"哨兵（0==null）
enum GravityAnomalyRoll:
    ZERO_GRAVITY = 1
    LOW_GRAVITY
    HIGH_GRAVITY
    NO_JUMP
# 低重力随机区间（重力百分比，区间内连续取值）
#!define EVT_DEBUFF_0_LOW_GRAVITY_MIN 10
#!define EVT_DEBUFF_0_LOW_GRAVITY_MAX 60
# 高重力随机区间（重力百分比，区间内连续取值）
#!define EVT_DEBUFF_0_HIGH_GRAVITY_MIN 130
#!define EVT_DEBUFF_0_HIGH_GRAVITY_MAX 250
# 收尾归还重力前等待禅雅塔结束悬浮的上限（秒，需覆盖其 1.5s 悬浮上限）
#!define EVT_DEBUFF_0_ZEN_HOVER_WAIT 2

# --- ID 1 (Debuff): 电磁脉冲 ---
# Duration（秒）
# 本事件的 Duration 遵循 HACK_DURATION
#!define EVT_DEBUFF_1_HACK_DURATION 8
# Weight（权重）
#!define EVT_DEBUFF_1_WEIGHT 1.5

# --- ID 2 (Debuff): 献祭 ---
# Duration（秒）
#!define EVT_DEBUFF_2_DURATION 30
# Weight（权重）
#!define EVT_DEBUFF_2_WEIGHT 1
#!define EVT_DEBUFF_2_DMG_PERCENT 0.1

# --- ID 3 (Debuff): 易损 ---
# Duration（秒）
#!define EVT_DEBUFF_3_DURATION 25
# Weight（权重）
#!define EVT_DEBUFF_3_WEIGHT 1.2
#!define EVT_DEBUFF_3_DMG_TAKEN 35

# --- ID 4 (Debuff): 限速40 ---
# Duration（秒）
#!define EVT_DEBUFF_4_DURATION 25
# Weight（权重）
#!define EVT_DEBUFF_4_WEIGHT 1.2
# 燃烧状态持续时间
#!define EVT_DEBUFF_4_BURN_DURATION 3

# DOT 伤害基数
#!define EVT_DEBUFF_4_DMG_BASE 25

# DOT 伤害百分比系数 (最大生命值)
#!define EVT_DEBUFF_4_DMG_PERCENT 0.075

# 检测周期 (秒)
#!define EVT_DEBUFF_4_CHECK_INTERVAL 1

# --- ID 5 (Debuff): 引力异常 ---
# Duration（秒）
#!define EVT_DEBUFF_5_DURATION 20
# Weight（权重）
#!define EVT_DEBUFF_5_WEIGHT 1.2
# 减速数值
#!define EVT_DEBUFF_5_SPEED_REDUCTION 50

# 牵引力度 (空中)
#!define EVT_DEBUFF_5_PULL_AIR 0.6

# 牵引力度 (地面)
#!define EVT_DEBUFF_5_PULL_GROUND 0.85

# 视觉特效
#!define EVT_DEBUFF_5_EFFECT Effect.SIGMA_GRAVITIC_FLUX_TARGET
#!define EVT_DEBUFF_5_SOUND Effect.SIGMA_GRAVITIC_FLUX_TARGET_SOUND

# --- ID 6 (Debuff): 骨质疏松 ---
# Duration（秒）
#!define EVT_DEBUFF_6_DURATION 30
# Weight（权重）
#!define EVT_DEBUFF_6_WEIGHT 1.2
# 每秒减少的速度 (%)
#!define EVT_DEBUFF_6_SPEED_DEC_PER_SEC 5

# 最大减速上限 (%)
#!define EVT_DEBUFF_6_MAX_SPEED_DEC -50

# --- ID 7 (Debuff): 电磁脉冲 ProMax ---
# Duration（秒）
#!define EVT_DEBUFF_7_DURATION 8
# Weight（权重）
#!define EVT_DEBUFF_7_WEIGHT 1.2
# 爆炸半径 (米)
#!define EVT_DEBUFF_7_RADIUS 75

# 基础黑客入侵持续时间 (秒)
#!define EVT_DEBUFF_7_HACK_BASE_DURATION 8

# 距离衰减系数 (每米减少的黑客时间)
#!define EVT_DEBUFF_7_DIST_FACTOR 0.08

# 黑客生效的最小阈值 (秒，低于此值不显示特效)
#!define EVT_DEBUFF_7_MIN_HACK_THRESHOLD 0.9

# EMP 视觉特效
#!define EVT_DEBUFF_7_EXPLOSION_EFFECT DynamicEffect.SOMBRA_EMP_EXPLOSION_EFFECT
#!define EVT_DEBUFF_7_HACK_EFFECT DynamicEffect.SOMBRA_HACKED_STARTING

# --- ID 8 (Debuff): 能量泄漏 ---
# Duration（秒）
#!define EVT_DEBUFF_8_DURATION 30
# Weight（权重）
#!define EVT_DEBUFF_8_WEIGHT 1
# 每次使用技能扣除的最大生命值百分比
#!define EVT_DEBUFF_8_DMG_PERCENT 0.25

# 触发间隔 (防止瞬发技能多次触发)
#!define EVT_DEBUFF_8_COOLDOWN 1

# --- ID 9 (Debuff): 有难同当 (伤害分摊) ---
# Duration（秒）
#!define EVT_DEBUFF_9_DURATION 30
# Weight（权重）
#!define EVT_DEBUFF_9_WEIGHT 0.4
# 扩散伤害系数 (承受原始伤害的百分比)
#!define EVT_DEBUFF_9_DMG_FACTOR 0.5

# 视觉特效
#!define EVT_DEBUFF_9_EFFECT Effect.TORBJORN_OVERLOADING

# --- ID 10 (Debuff): 狂欢盛宴 (阵亡惩罚) ---
# Duration（秒）
#!define EVT_DEBUFF_10_DURATION 30
# Weight（权重）
#!define EVT_DEBUFF_10_WEIGHT 0.8
# 增加的狂暴时间 (秒)
#!define EVT_DEBUFF_10_BERSERK_ADD 10

# 冷却时间/触发间隔 (秒)
#!define EVT_DEBUFF_10_COOLDOWN 5

# --- ID 11 (Debuff): 归于大地 ---
# Duration（秒）
#!define EVT_DEBUFF_11_DURATION 4
# Weight（权重）
#!define EVT_DEBUFF_11_WEIGHT 0.6
# 延迟时间 (秒)
#!define EVT_DEBUFF_11_DELAY 1.5

# 击倒持续时间
#!define EVT_DEBUFF_11_KNOCKDOWN_DURATION 2.5

# --- ID 13 (Debuff): 减半 ---
# Duration（秒）
#!define EVT_DEBUFF_13_DURATION 30
# Weight（权重）
#!define EVT_DEBUFF_13_WEIGHT 1
# 斩杀阈值 (5%)
#!define EVT_DEBUFF_13_EXECUTE_THRESHOLD 0.05

# 扣血比例 (当前血量的 50%)
#!define EVT_DEBUFF_13_DAMAGE_PERCENT 0.5

# 触发间隔 (秒)
#!define EVT_DEBUFF_13_INTERVAL 3

# 斩杀特效
#!define EVT_DEBUFF_13_EXECUTE_EFFECT DynamicEffect.DVA_SELF_DESTRUCT_EXPLOSION

# 扣血特效
#!define EVT_DEBUFF_13_DAMAGE_EFFECT DynamicEffect.ZARYA_PARTICLE_CANNON_EXPLOSION

# --- ID 14 (Debuff): 舍己为人 ---
# Duration（秒）
#!define EVT_DEBUFF_14_DURATION 5
# Weight（权重）
#!define EVT_DEBUFF_14_WEIGHT 0.6
# 触发事件所需的最低最大生命值 (避免脆皮触发后直接暴毙)
#!define EVT_DEBUFF_14_MIN_MAX_HP 125

# 转移给每个队友的心之钢层数
#!define EVT_DEBUFF_14_STACKS_GIVE 2

# 自身扣除的心之钢层数系数 (每有一个队友扣除多少层)
#!define EVT_DEBUFF_14_STACKS_TAKE 2

# 视觉特效
#!define EVT_DEBUFF_14_EFFECT_TAKE DynamicEffect.ORISA_HALT_IMPLOSION
#!define EVT_DEBUFF_14_EFFECT_GIVE DynamicEffect.GOOD_PICKUP_EFFECT

# --- ID 15 (Debuff): 保持距离 (易伤光环) ---
# Duration（秒）
#!define EVT_DEBUFF_15_DURATION 45
# Weight（权重）
#!define EVT_DEBUFF_15_WEIGHT 1
#!define EVT_DEBUFF_15_RADIUS 25

# 易伤计算：vul = clamp( (START_DIST - dist) * FACTOR, 0, MAX )
#!define EVT_DEBUFF_15_START_DIST 25
#!define EVT_DEBUFF_15_FACTOR 3
#!define EVT_DEBUFF_15_MAX 75

# 循环间隔 (秒)
#!define EVT_DEBUFF_15_INTERVAL 1

# --- ID 19 (Debuff): 登月火箭 ---
# Duration（秒）
#!define EVT_DEBUFF_20_DURATION 5
# Weight（权重）
#!define EVT_DEBUFF_20_WEIGHT 1.4
#!define EVT_DEBUFF_20_GRAVITY 5
#!define EVT_DEBUFF_20_UPWARD_IMPULSE 95
#!define EVT_DEBUFF_20_LAUNCH_DELAY 0.32

# --- ID 20 (Debuff): 阿德勒斯布鲁恩的冤魂 ---
# Duration（秒）
#!define EVT_DEBUFF_21_DURATION 60
# Weight（权重）
#!define EVT_DEBUFF_21_WEIGHT 0.4
# 每秒生命转移量的最大生命值系数（乘以持有者自身消灭数）
#!define EVT_DEBUFF_21_DRAIN_MAXHP_FACTOR 0.02
# 生命转移结算间隔（秒）
#!define EVT_DEBUFF_21_DRAIN_INTERVAL 1
# 阵亡结算：持有者永久损失的治疗强度（百分点），由其他友方均分获得
#!define EVT_DEBUFF_21_DEATH_HEAL_PERMA -50

# --- ID 21 (Debuff): 缺德导航 ---
# Duration（秒）
#!define EVT_DEBUFF_22_DURATION 40
# Weight（权重）
#!define EVT_DEBUFF_22_WEIGHT 1.2
#!define EVT_DEBUFF_22_INTERVAL 5
#!define EVT_DEBUFF_22_IMPULSE 230

# --- ID 22 (Debuff): 超重背包 ---
# Duration（秒）
#!define EVT_DEBUFF_23_DURATION 45
# Weight（权重）
#!define EVT_DEBUFF_23_WEIGHT 1.4
#!define EVT_DEBUFF_23_HP_UNIT 100
#!define EVT_DEBUFF_23_DMG_TAKEN_PER_UNIT 10
#!define EVT_DEBUFF_23_REFRESH_INTERVAL 0.25

# --- ID 25 (Debuff): 静电力场 ---
# Duration（秒）
#!define EVT_DEBUFF_25_DURATION 30
# Weight（权重）
#!define EVT_DEBUFF_25_WEIGHT 0.8
# 触发距离 (米)
#!define EVT_DEBUFF_25_TRIGGER_RADIUS 6
# 击退冲量
#!define EVT_DEBUFF_25_IMPULSE 150
# 击晕时长 (秒)，仅作用于事件持有者
#!define EVT_DEBUFF_25_STUN 0.75
# 触发保护 (秒，触发后该窗口内不再判定)
#!define EVT_DEBUFF_25_TRIGGER_PROTECTION 1.5
# 近身扫描间隔 (秒)
#!define EVT_DEBUFF_25_SCAN_INTERVAL 0.25

# --- ID 26 (Debuff): 命运赋格曲 ---
# Duration（秒）
#!define EVT_DEBUFF_26_DURATION 60
# Weight（权重）
#!define EVT_DEBUFF_26_WEIGHT 0.8
# 额外伤害延迟（秒）与占原伤害的百分比
#!define EVT_DEBUFF_26_DELAY 1.5
#!define EVT_DEBUFF_26_DAMAGE_PERCENT 100

# -----------------------------------------------------------------------------
# MECH 事件（按ID排序）

# --- ID 29 (Mech): 赌徒：21点 ---
# Duration（秒）
#!define EVT_MECH_29_DURATION 90
# Weight（权重）
#!define EVT_MECH_29_WEIGHT 1
# 每次买入的筹码 = 买入时当前心之钢层数 × 此比例（至少 1 层，不超过现有层数），立即从心之钢扣除
#!define EVT_MECH_29_POOL_RATIO 0.25
# 获胜时返还的筹码倍数（含本金）
#!define EVT_MECH_29_WIN_MULTIPLIER 2.5
# 单手结算筹码上限（层）；防止连胜指数增长撑爆心之钢与生命值
#!define EVT_MECH_29_MAX_CHIPS 2000
# 事件剩余时间不超过此值时：自动停牌结算并兑回筹码（秒）
#!define EVT_MECH_29_END_GUARD 3
# 事件剩余时间不超过此值时不再买入或发牌（秒）
#!define EVT_MECH_29_MIN_DEAL_TIME 6
# -----------------------------------------------------------------------------

# --- ID 0 (Mech/Special): 极限挑战 ---
# Duration（秒）
#!define EVT_MECH_0_DURATION 60
# Weight（权重）
#!define EVT_MECH_0_WEIGHT 0.8
# 锁定的生命值比例 (30%)
#!define EVT_MECH_0_HP_PERCENT 0.12

# 获得的伤害减免 (%) -99% 几乎无敌
#!define EVT_MECH_0_DMG_TAKEN -99

# 禁疗数值 (绝对禁止)
#!define EVT_MECH_0_HEAL_BAN -1000

# 视觉特效
#!define EVT_MECH_0_EFFECT Effect.ANA_BIOTIC_GRENADE_NO_HEALING
#!define EVT_MECH_0_SOUND DynamicEffect.ANA_BIOTIC_GRENAGE_NO_HEALING_SOUND

# --- ID 1 (Mech): 赌徒 ---
# Duration（秒）
#!define EVT_MECH_1_DURATION 15
# Weight（权重）
#!define EVT_MECH_1_WEIGHT 1.4
# 获胜概率 (%)
#!define EVT_MECH_1_WIN_RATE 50

# 失败赌注 (心之钢层数，进入赌徒奖池)
#!define EVT_MECH_1_STAKE 8

# 获胜基础奖励 (心之钢层数，仍应用 GAIN_MULTIPLIER)
#!define EVT_MECH_1_REWARD_STACKS 10

# 赌徒连胜计数上限 (用于HUD显示赌王称号等)
#!define EVT_MECH_1_WIN_STREAK_CAP 5

# --- ID 3 (Mech): 悄悄地进村 ---
# Duration（秒）
#!define EVT_MECH_3_DURATION 30
# Weight（权重）
#!define EVT_MECH_3_WEIGHT 1.2
# 蹲下移动时的移速加成 (%)
#!define EVT_MECH_3_SPEED_BOOST 300

# 蹲下移动时每秒损失的最大生命值比例
#!define EVT_MECH_3_HP_COST_RATIO 0.1

# 扣血间隔 (秒)
#!define EVT_MECH_3_TICK_INTERVAL 1

# --- ID 4 (Mech): 刹车失灵 ---
# Duration（秒）
#!define EVT_MECH_4_DURATION 45
# Weight（权重）
#!define EVT_MECH_4_WEIGHT 0.8
# 最大加速上限 (%)
#!define EVT_MECH_4_MAX_SPEED 75

# 加速步长 (%)
#!define EVT_MECH_4_SPEED_INC 5

# 最大减伤上限 (%)
#!define EVT_MECH_4_MAX_DMG_TAKEN -50

# 减伤步长 (%)
#!define EVT_MECH_4_DMG_TAKEN_INC 5

# 更新间隔 (秒)
#!define EVT_MECH_4_INTERVAL 1

# --- ID 5 (Mech): 屁动力 ---
# Duration（秒）
#!define EVT_MECH_5_DURATION 30
# Weight（权重）
#!define EVT_MECH_5_WEIGHT 1
# 喷射造成的减伤 (%)
#!define EVT_MECH_5_DMG_TAKEN -25

# 喷射力度
#!define EVT_MECH_5_IMPULSE 15

# 视觉特效
#!define EVT_MECH_5_EFFECT Effect.ANA_NANO_BOOSTED

# --- ID 6 (Mech): 赌徒：竞速挑战 ---
# Duration（秒）
#!define EVT_MECH_6_DURATION 15
# Weight（权重）
#!define EVT_MECH_6_WEIGHT 0.8
# 触发赌博消耗的心之钢层数
#!define EVT_MECH_6_HEARTSTEEL_COST 2

# 连续区间阈值：0 <= roll <= 49 => 49%
#!define EVT_MECH_6_PROB_WIN_NORMAL 49

# 连续区间阈值：49 < roll <= 98 => 49%
#!define EVT_MECH_6_PROB_LOSE_NORMAL 98

# 连续区间阈值：98 < roll <= 99 => 1%
#!define EVT_MECH_6_PROB_WIN_RARE 99
# (剩余 99 < roll <= 100 就是稀有失败，约 1%)

# 普通奖励/惩罚数值 (移速 %)
#!define EVT_MECH_6_VAL_NORMAL 5

# 稀有奖励/惩罚数值 (移速 %)
#!define EVT_MECH_6_VAL_RARE 12

# --- ID 7 (Mech/Special): 作弊：我要验牌 ---
# Duration（秒）
#!define EVT_MECH_7_DURATION 15
# Weight（权重）
#!define EVT_MECH_7_WEIGHT 1.4
#!define EVT_MECH_7_HEART_STEEL_COST 2

# --- ID 8 (Mech/Special): 赌徒：短期投资 (交易) ---
# Duration（秒）
#!define EVT_MECH_8_DURATION 15
# Weight（权重）
#!define EVT_MECH_8_WEIGHT 1

# 胜率阈值：random.randint(0,99) < 阈值 则胜
#!define EVT_MECH_8_WIN_CHANCE 25

# 胜利奖励：心之钢层数
#!define EVT_MECH_8_REWARD_STACKS 32

# 提示文本：合约生效的“未来 N 个事件”
#!define EVT_MECH_8_CONTRACT_EVENTS 3

# --- ID 10 (Mech): 作弊：跳过 ---
# Duration（秒）
#!define EVT_MECH_10_DURATION 30
# Weight（权重）
#!define EVT_MECH_10_WEIGHT 0.6

# --- ID 11 (Mech/Special): 俄罗斯套娃 (变小复活) ---
# Duration（秒）
#!define EVT_MECH_11_DURATION 60
# Weight（权重）
#!define EVT_MECH_11_WEIGHT 0.6

# 复活等待时间 (秒)
#!define EVT_MECH_11_RESURRECT_DELAY 2

# 体型缩放：scale = max(minScale, 1 - step * eventSize)
#!define EVT_MECH_11_SIZE_STEP 0.08
#!define EVT_MECH_11_SIZE_MIN 0.2

# 语音音高：pitch = max(minPitch, 1 + step * eventSize)
#!define EVT_MECH_11_PITCH_STEP 0.05
#!define EVT_MECH_11_PITCH_MIN 1.8

# 死亡后获得的移速加成（叠加到 mod_speed_event）
#!define EVT_MECH_11_SPEED_STEP 5

# --- ID 12 (Mech/Special): 赌徒：长期投资 (豪赌) ---
# Duration（秒）
#!define EVT_MECH_12_DURATION 15
# Weight（权重）
#!define EVT_MECH_12_WEIGHT 0.8

# 胜率阈值：random.randint(0, 99) < 阈值 则胜
#!define EVT_MECH_12_WIN_CHANCE 90

# 胜利奖励：心之钢层数
#!define EVT_MECH_12_REWARD_STACKS 10

# 提示文本：合约生效的“未来 N 个事件”
#!define EVT_MECH_12_CONTRACT_EVENTS 5

# --- ID 13 (Mech/Special): 瓦尔基里降临 ---
# Duration（秒）
#!define EVT_MECH_13_DURATION 120
# Weight（权重）
#!define EVT_MECH_13_WEIGHT 0.25

# 体型血量倍率（用于 sizeHealth）
#!define EVT_MECH_13_SIZE_HEALTH 10

# --- ID 13 (Mech/Special): 瓦尔基里降临 (受击充能/开大回血) ---

# 受击时增加的大招充能
#!define EVT_MECH_13_ULT_CHARGE_GAIN 10

# 受击充能触发间隔 (秒)
#!define EVT_MECH_13_ULT_CHARGE_INTERVAL 0.5

# eventTargetHP 平滑系数
#!define EVT_MECH_13_HEAL_SMOOTHING 0.85

# 每跳回血：MaxHP * percent
#!define EVT_MECH_13_HEAL_TICK_PERCENT 0.04

# 回血 tick 间隔 (秒)
#!define EVT_MECH_13_HEAL_TICK_INTERVAL 0.2

# --- ID 14 (Mech/Special): 三位一体 (SSR) ---
# Duration（秒）
#!define EVT_MECH_14_DURATION 120
# Weight（权重）
#!define EVT_MECH_14_WEIGHT 0.4

# 减伤上限 (%)
#!define EVT_MECH_14_DMG_REDUCE_CAP 85

# 减伤成长：reduce = min(cap, MaxHP / divisor)
#!define EVT_MECH_14_DMG_REDUCE_DIVISOR 25

# 移速系数：speed = (-mod_dmg_taken) * factor
#!define EVT_MECH_14_SPEED_FACTOR 2.5

# 心之钢每跳增加量
#!define EVT_MECH_14_HEART_STEEL_PER_TICK 1

# 循环间隔 (秒)
#!define EVT_MECH_14_INTERVAL 4

# --- ID 17 (Mech/Special): 赌徒：梭哈艺术 ---
#!define EVT_MECH_17_DURATION 15
#!define EVT_MECH_17_WEIGHT 0.8
#!define EVT_MECH_17_WIN_RATE 10
#!define EVT_MECH_17_STAKE_RATIO 0.25
#!define EVT_MECH_17_MAX_BETS 4
#!define EVT_MECH_17_WIN_MULTIPLIER 8

# --- ID 18 (Mech): 吸血鬼 ---
#!define EVT_MECH_18_DURATION 45
#!define EVT_MECH_18_WEIGHT 0.4
#!define EVT_MECH_18_DRAIN_FLAT 10
#!define EVT_MECH_18_DRAIN_MAXHP_FACTOR 0.02
#!define EVT_MECH_18_INTERVAL 1
#!define EVT_MECH_18_KILL_HEAL_PERMA 5

#!define EVT_MECH_19_DURATION 15
#!define EVT_MECH_19_WEIGHT 1.6
#!define EVT_MECH_19_LUCK_SHIFT 2

# --- ID 20 (Mech/Special): 赌徒：孤注一掷 ---
#!define EVT_MECH_20_DURATION 15
#!define EVT_MECH_20_WEIGHT 0.9
#!define EVT_MECH_20_WIN_RATE 50
# 获胜即时治疗 (各接收者最大生命值比例)
#!define EVT_MECH_20_HEAL_MAXHP_FACTOR 1
# 获胜持续治疗时长 (秒)
#!define EVT_MECH_20_HOT_DURATION 5
# 持续治疗速率 (各接收者每秒最大生命值比例)
#!define EVT_MECH_20_HOT_MAXHP_FACTOR 0.5

# --- ID 22 (Mech/Special): 作弊：暗箱操作 ---
#!define EVT_MECH_22_DURATION 15
#!define EVT_MECH_22_WEIGHT 0.8
#!define EVT_MECH_22_HEART_STEEL_COST 4

# --- ID 23 (Mech/Special): 镜像反转 ---
#!define EVT_MECH_23_DURATION 15
#!define EVT_MECH_23_WEIGHT 1
enum MirrorInversionStat:
    DAMAGE = 0
    SPEED
    HEALING
    HEART_STEEL

# --- ID 24 (Mech/Special): 赌徒：赢家通吃 ---
#!define EVT_MECH_24_DURATION 15
#!define EVT_MECH_24_WEIGHT 0.8
#!define EVT_MECH_24_STAKE_RATIO 0.25
#!define EVT_MECH_24_WIN_RATE 10
#!define EVT_MECH_24_POOL_MIN 8
#!define EVT_MECH_24_PLAYER_STACKS_MIN 4

# --- ID 25 (Mech): 先知（2026-12-24 已退役：退出活跃目录，保留常量与 EventId 值作下线记录） ---
# Duration（秒）
#!define EVT_MECH_25_DURATION 120
# Weight（权重）
#!define EVT_MECH_25_WEIGHT 0.8


# --- ID 27 (Mech): 命运狂想曲 ---
# Duration（秒）
#!define EVT_MECH_27_DURATION 60
# Weight（权重）
#!define EVT_MECH_27_WEIGHT 0.8
# 伤害减免上限（%）。设计稿未写上限，暂定 90 以避免无敌，待 owner 确认
#!define EVT_MECH_27_MAX_REDUCTION 90

# --- ID 28 (Mech): 变形大师 ---
# Duration（秒），暂定值，待 owner 确认
#!define EVT_MECH_28_DURATION 90
# Weight（权重），暂定值，待 owner 确认
#!define EVT_MECH_28_WEIGHT 0.8
# 巨大膨胀：体型倍率、额外生命值(%)、减伤(%)
#!define EVT_MECH_28_GIANT_SCALE 4
#!define EVT_MECH_28_GIANT_BONUS_HP 2000
#!define EVT_MECH_28_GIANT_DMG_REDUCTION 25
# 迷你形态：体型倍率、最大生命值降低(%)、移速加成(%)
#!define EVT_MECH_28_MINI_SCALE 0.3
#!define EVT_MECH_28_MINI_HP_CUT 50
#!define EVT_MECH_28_MINI_SPEED_BOOST 50
# 语音音高
#!define EVT_MECH_28_GIANT_VOICE_PITCH 0.5
#!define EVT_MECH_28_MINI_VOICE_PITCH 1.9

# --- ID 26 (Mech/Cheat): 作弊：循环往复（2026-12-24 已退役：退出活跃目录，保留常量与 EventId 值作下线记录） ---
# Duration（秒）
#!define EVT_MECH_26_DURATION 15
# Weight（权重）
#!define EVT_MECH_26_WEIGHT 0.6

# --- ID 30 (Mech/Chaos): 混沌：普通 ---
#!define EVT_MECH_30_DURATION 15
#!define EVT_MECH_30_WEIGHT 1

# --- ID 31 (Mech/Chaos): 混沌：质变 ---
#!define EVT_MECH_31_DURATION 15
#!define EVT_MECH_31_WEIGHT 0.8

# --- ID 32 (Mech/Chaos): 混沌：金色传说 ---
#!define EVT_MECH_32_DURATION 15
#!define EVT_MECH_32_WEIGHT 0.6

# --- ID 33 (Mech/Chaos): 潘多拉的魔盒 ---
#!define EVT_MECH_33_DURATION 15
#!define EVT_MECH_33_WEIGHT 0.8
# 潘多拉的魔盒：永久属性点数换算（1 单位 = 10 层心之钢 = 8% 移速 = 20% 治疗强度 = 4% 减伤）
#!define EVT_PANDORA_HEART_STEEL_PER_UNIT 10
#!define EVT_PANDORA_SPEED_PER_UNIT 8
#!define EVT_PANDORA_HEAL_PER_UNIT 20
#!define EVT_PANDORA_DR_PER_UNIT 4
# 潘多拉重分上限（与全局永久属性上限解耦）：心之钢 200 层 / 移速 50% / 减伤 50%；治疗强度不设上限
#!define EVT_PANDORA_SPEED_CAP 50
#!define EVT_PANDORA_DR_CAP 50
# 当前永久属性折算点数（负数计入净额；客户端/服务端同式）
#!define PANDORA_ATTRIBUTE_POINTS(player) ((player).heart_steel[HeartSteelData.STACKS] / EVT_PANDORA_HEART_STEEL_PER_UNIT + (player).mod_speed_perma / EVT_PANDORA_SPEED_PER_UNIT + (player).mod_heal_perma / EVT_PANDORA_HEAL_PER_UNIT + negToPos((player).mod_dmg_perma) / EVT_PANDORA_DR_PER_UNIT)

# -----------------------------------------------------------------------------
# 永久属性叠属性（属性叠属性：增益 / 减益、奥利维娅的礼物、潘多拉的魔盒共用）
# -----------------------------------------------------------------------------
# 上下限（属性显示单位）：心之钢层数 / 移速% / 治疗强度% / 伤害减免%
#!define EVT_ATTR_HEART_STEEL_CAP 200
#!define EVT_ATTR_SPEED_MIN -40
#!define EVT_ATTR_SPEED_MAX 30
#!define EVT_ATTR_HEAL_MIN -50
#!define EVT_ATTR_HEAL_MAX 60
#!define EVT_ATTR_DR_MIN 0
#!define EVT_ATTR_DR_MAX 20
# 属性叠属性：增益/减益单步数值（心之钢层 / 移速% / 治疗强度% / 减伤%）
#!define EVT_ATTR_HEART_STEEL_STEP 8
#!define EVT_ATTR_SPEED_STEP 6
#!define EVT_ATTR_HEAL_STEP 15
#!define EVT_ATTR_DR_STEP 3

# --- ID 41 (Buff): 属性叠属性：增益 ---
# Duration（秒）
#!define EVT_BUFF_41_DURATION 5
# Weight（权重，与平台同步值一致）
#!define EVT_BUFF_41_WEIGHT 0.6

# --- ID 27 (Debuff): 属性叠属性：减益 ---
# Duration（秒）
#!define EVT_DEBUFF_27_DURATION 5
# Weight（权重，与平台同步值一致）
#!define EVT_DEBUFF_27_WEIGHT 0.6

# --- ID 34 (Mech): 属性叠属性：机制 ---
# Duration（秒）
#!define EVT_MECH_34_DURATION 5
# Weight（权重，与平台同步值一致）
#!define EVT_MECH_34_WEIGHT 0.6

# -----------------------------------------------------------------------------
