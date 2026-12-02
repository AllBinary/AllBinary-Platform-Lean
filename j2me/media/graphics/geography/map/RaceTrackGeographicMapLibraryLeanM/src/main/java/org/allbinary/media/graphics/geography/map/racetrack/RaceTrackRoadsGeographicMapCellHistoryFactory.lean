-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RaceTrackRoadsGeographicMapCellHistoryFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "RaceTrackRoadsGeographicMapCellHistoryFactory" "geographicMapCellHistory" (<- JR.new "GeographicMapCellHistory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "RaceTrackRoadsGeographicMapCellHistoryFactory" "geographicMapCellHistory")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RaceTrackRoadsGeographicMapCellHistoryFactory",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("geographicMapCellHistory", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RaceTrackRoadsGeographicMapCellHistoryFactory


