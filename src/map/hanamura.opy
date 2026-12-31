#!mainFile "../main.opy"

#!optimizeStrict

# BEGIN AUTO-GENERATED PLATFORM MAP REVISION
# Source: OWBastion Agents API

macro platformMapRevision_HANAMURA_DEFAULT():
    __currentMapText___ = "花村"
    __currentMapClassicText___ = STR_HUD_MAP_CLASSIC_SUFFIX.format("花村")

    bastionPosition = mapPositionPool.slice(249, 11)
    # (-19.486, 7.268, -84.64)
    # (2.807, 5, -71.176)
    # (-14.682, 3, -42.659)
    # (-2.195, 0.649, -53.808)
    # (42.514, 1.585, -57.729)
    # (35.735, 2.002, -24.213)
    # (6.352, 8.059, -11.463)
    # (18.229, 9.604, 14.806)
    # (49.375, 14.557, 18.15)
    # (45.582, 6.009, -9.355)
    # (56.387, 4.257, 13.861)
    resetPosition = mapPositionPool[260] # (-34.66, 1, -98.8)
    endPosition = mapPositionPool[261] # (49.02, 6, 18.79)
    thirdPersonPosition = mapPositionPool[262] # (-30.39, 1, -102.96)
    creditsPosition = mapPositionPool[263] # (-48.1, 2.5, -116.08)

macro platformMapRevision_HANAMURA_CLASSIC():
    __currentMapText___ = STR_HUD_MAP_CLASSIC_SUFFIX.format("花村")
    __currentMapClassicText___ = STR_HUD_MAP_CLASSIC_SUFFIX.format("花村")

    bastionPosition = mapPositionPool.slice(264, 6)
    # (-15.46, 9.68, -89.3)
    # (1.87, 5, -41.04)
    # (-6.95, 8.01, -10.86)
    # (27, 0, -7.87)
    # (34.66, 6, 16.47)
    # (63.63, 6, -11.98)
    resetPosition = mapPositionPool[270] # (-46.98, 1, -101.54)
    endPosition = mapPositionPool[271] # (72.38, -1.96, -0.16)
    thirdPersonPosition = mapPositionPool[272] # (-33.2, 1, -115.04)
    creditsPosition = mapPositionPool[263] # (-48.1, 2.5, -116.08)

# END AUTO-GENERATED PLATFORM MAP REVISION


macro mapRevision_HANAMURA_WINTER_LIMITED():
    __currentMapText___ = "花村"
    bastionPosition = [vect(-19.464, 7.274, -84.814), vect(-10.357, 4.929, -38.145), vect(-1.12, 7, -91.927), vect(-6.925, 1.093, -38.207), vect(1.589, 4.088, -58.699), vect(40.888, 2, -34.794), vect(-9.204, 5.008, -34.8), vect(-5.582, 8.013, -11.464), vect(7.939, 12.039, 25.047), vect(27.989, 10.467, 6.444), vect(39.338, -0.079, -10.539), vect(12.511, 0, 9.659)]
    resetPosition = vect(-30.1, 1, -102.57)
    endPosition = vect(67.92, -1.57, -13.18)
    thirdPersonPosition = vect(-34.36, 1, -98.33)
    creditsPosition = vect(-45.96, 1, -118.1)
    mapPositionPool = []
    __currentMapClassicText___ = "ミ櫻花落亽噯成殤"


rule "map - 花村":
    @Condition __currentMap___ == Map.HANAMURA

    if classicMapVariant == CLASSIC_MAP_VARIANT_HANAMURA:
        platformMapRevision_HANAMURA_CLASSIC()
    else:
        platformMapRevision_HANAMURA_DEFAULT()
    mapPositionPool = []
    __currentMapClassicText___ = "ミ櫻花落亽噯成殤"


rule "map - 圣诞节花村":
    @Condition __currentMap___ == Map.HANAMURA_WINTER or __currentMap___ == 1848

    mapRevision_HANAMURA_WINTER_LIMITED()
