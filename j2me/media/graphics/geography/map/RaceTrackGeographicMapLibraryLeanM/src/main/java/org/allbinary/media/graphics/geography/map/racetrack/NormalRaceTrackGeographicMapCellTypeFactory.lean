-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NormalRaceTrackGeographicMapCellTypeFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "NormalRaceTrackGeographicMapCellTypeFactory" "instanceC" (<- JR.new "NormalRaceTrackGeographicMapCellTypeFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "NormalRaceTrackGeographicMapCellTypeFactory" "instanceC")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "RaceTrackGeographicMapCellTypeFactory" this #[]
    let _ <- jfields this
    JR.setInherited this "NormalRaceTrackGeographicMapCellTypeFactory" "EMPTY_CELL_TYPE" (<- JR.getField (<- JR.callStatic "EmptyRaceRaceTrackGeographicMapCellTypeFactory" "getInstance_0" #[]) "EMPTY_CELL_TYPE")
    JR.setInherited this "NormalRaceTrackGeographicMapCellTypeFactory" "EASY_CELL_TYPE" (<- JR.getInherited this "NormalRaceTrackGeographicMapCellTypeFactory" "EMPTY_CELL_TYPE")
    JR.setInherited this "NormalRaceTrackGeographicMapCellTypeFactory" "FINISH_LINE_ROAD_CELL_TYPE" (<- JR.getInherited this "NormalRaceTrackGeographicMapCellTypeFactory" "DEFAULT_FINISH_LINE_ROAD_CELL_TYPE")
    pure this

initialize JR.registerClass {
    name := "NormalRaceTrackGeographicMapCellTypeFactory",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.NormalRaceTrackGeographicMapCellTypeFactory",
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

end jclass_NormalRaceTrackGeographicMapCellTypeFactory


