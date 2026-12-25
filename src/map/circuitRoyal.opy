#!mainFile "../main.opy"

#!optimizeStrict

# BEGIN AUTO-GENERATED PLATFORM MAP REVISION
# Source: OWBastion Agents API

macro platformMapRevision_CIRCUIT_ROYAL_DEFAULT():
    __currentMapText___ = "皇家赛道"
    __currentMapClassicText___ = STR_HUD_MAP_CLASSIC_SUFFIX.format("皇家赛道")

    bastionPosition = mapPositionPool.slice(161, 11)
    # (97.763, 15.967, 29.045)
    # (64.607, 19.071, 23.437)
    # (61.918, 17.956, 15.709)
    # (88.977, 14.931, -25.352)
    # (59.133, 29.301, -30.146)
    # (13.16, 16.52, -44.31)
    # (10.33, 6, 5.54)
    # (-23.15, 7.58, 19.14)
    # (-15.61, 13, -45.26)
    # (-40.6, 4.25, -35.79)
    # (-67.822, 6.067, -43.245)
    resetPosition = mapPositionPool[172] # (129.68, 10, 0.04)
    endPosition = mapPositionPool[173] # (-45.08, 10, -13.37)
    thirdPersonPosition = mapPositionPool[174] # (135.08, 10, -3.31)
    creditsPosition = mapPositionPool[175] # (147.52, 11.5, -10.9)

macro platformMapRevision_CIRCUIT_ROYAL_CLASSIC():
    __currentMapText___ = STR_HUD_MAP_CLASSIC_SUFFIX.format("皇家赛道")
    __currentMapClassicText___ = STR_HUD_MAP_CLASSIC_SUFFIX.format("皇家赛道")

    bastionPosition = mapPositionPool.slice(176, 7)
    # (105.65, 15.95, 14.28)
    # (56.16, 18.97, 21.78)
    # (12.3, 13.18, -27.04)
    # (-28.93, 11, -3.85)
    # (-14.51, 8, -34.71)
    # (-62.89, 13.3, -45.44)
    # (-46.18, 4.22, -69.18)
    resetPosition = mapPositionPool[172] # (129.68, 10, 0.04)
    endPosition = mapPositionPool[183] # (-76.75, 4.03, -74.17)
    thirdPersonPosition = mapPositionPool[174] # (135.08, 10, -3.31)
    creditsPosition = mapPositionPool[175] # (147.52, 11.5, -10.9)

# END AUTO-GENERATED PLATFORM MAP REVISION


rule "map - 皇家赛道":
    @Condition __currentMap___ == Map.CIRCUIT_ROYAL

    if classicMapVariant == CLASSIC_MAP_VARIANT_CIRCUIT_ROYAL:
        platformMapRevision_CIRCUIT_ROYAL_CLASSIC()
    else:
        platformMapRevision_CIRCUIT_ROYAL_DEFAULT()
    mapPositionPool = []
    __currentMapClassicText___ = "賽檤の盡頭灬只剩莪"
    startForcingSpawn(Team.1, 2)
