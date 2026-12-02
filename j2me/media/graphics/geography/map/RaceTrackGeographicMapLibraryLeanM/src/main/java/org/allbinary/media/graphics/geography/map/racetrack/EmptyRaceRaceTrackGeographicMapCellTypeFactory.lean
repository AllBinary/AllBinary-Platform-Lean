-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_EmptyRaceRaceTrackGeographicMapCellTypeFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "EmptyRaceRaceTrackGeographicMapCellTypeFactory" "instanceC" (<- JR.new "EmptyRaceRaceTrackGeographicMapCellTypeFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "EmptyRaceRaceTrackGeographicMapCellTypeFactory" "instanceC")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "RaceTrackGeographicMapCellTypeFactory" this #[]
    let _ <- jfields this
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setInherited this "EmptyRaceRaceTrackGeographicMapCellTypeFactory" "EMPTY_CELL_TYPE" (<- JR.new "RaceTrackGeographicMapCellType" #[(<- JR.getField l_commonStrings "EMPTY"), (JV.int 0), (<- JR.getField (<- JR.callStatic "PathFindingNodeCostInfoData" "getInstance_0" #[]) "MAX_NODE_COST"), (JV.int 1)])
    JR.setInherited this "EmptyRaceRaceTrackGeographicMapCellTypeFactory" "EASY_CELL_TYPE" (<- JR.new "RaceTrackGeographicMapCellType" #[(JV.str "Easy"), (JV.int 19), (JV.int 1), (JV.int 0)])
    JR.setInherited this "EmptyRaceRaceTrackGeographicMapCellTypeFactory" "FINISH_LINE_ROAD_CELL_TYPE" (<- JR.getInherited this "EmptyRaceRaceTrackGeographicMapCellTypeFactory" "DEFAULT_FINISH_LINE_ROAD_CELL_TYPE")
    pure this

initialize JR.registerClass {
    name := "EmptyRaceRaceTrackGeographicMapCellTypeFactory",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.EmptyRaceRaceTrackGeographicMapCellTypeFactory",
    super := "RaceTrackGeographicMapCellTypeFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instanceC", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_EmptyRaceRaceTrackGeographicMapCellTypeFactory


