#!mainFile "../main.opy"

#Only remove the following directive if the gamemode does not use tricks such as A+0, A*0, "am" == "**", etc which would otherwise be optimized out.
#!optimizeStrict

# BEGIN AUTO-GENERATED PLATFORM MAP REVISION
# Source: OWBastion Agents API
macro platformMapRevision_BLIZZARD_WORLD_DEFAULT():
    __currentMapText___ = "暴雪世界"

    bastionPosition = mapPositionPool.slice(81, 12)
    # (-139.517, 3.871, 107.078)
    # (-115.645, 4.912, 99.868)
    # (-118.163, 4.639, 126.638)
    # (-105.854, 0.99, 157.354)
    # (-61.455, 7.02, 128.979)
    # (-38.583, 9.284, 103.79)
    # (-36.426, 5.883, 68.276)
    # (-47.832, 7.351, 84.935)
    # (3.004, 11.256, 60.072)
    # (3.136, 5.032, 45.074)
    # (-12.944, 5.605, 25.55)
    # (2.772, -6.5, -6.9)
    resetPosition = mapPositionPool[93] # (-150.25, 0.83, 104.51)
    endPosition = mapPositionPool[94] # (26.53, -4.1, -7.83)
    thirdPersonPosition = mapPositionPool[95] # (-149.17, 0.83, 100.85)
    creditsPosition = mapPositionPool[96] # (-170.8, 3.65, 96.45)

# END AUTO-GENERATED PLATFORM MAP REVISION


rule "map - blizzworld":
    @Condition __currentMap___ == Map.BLIZZ_WORLD or __currentMap___ == 1228
    
    platformMapRevision_BLIZZARD_WORLD_DEFAULT()
    mapPositionPool = []
    __currentMapText___ = "暴雪世界"
    startForcingSpawn(Team.1, 2)
