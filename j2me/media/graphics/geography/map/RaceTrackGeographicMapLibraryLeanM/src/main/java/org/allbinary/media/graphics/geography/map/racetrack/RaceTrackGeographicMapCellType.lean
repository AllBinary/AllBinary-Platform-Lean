-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RaceTrackGeographicMapCellType

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getTravelCost_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "travelCost"))


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_type : JV := (JR.asI (JR.arg jargs 1))
    let mut l_travelCost : JV := (JR.asI (JR.arg jargs 2))
    let mut l_reset : JV := (JR.asI (JR.arg jargs 3))
    let _ <- JR.superInit "GeographicMapCellType" this #[l_type, l_reset]
    let _ <- jfields this
    JR.setField this "name" l_name
    JR.setField this "travelCost" (JR.asI l_travelCost)
    pure this

initialize JR.registerClass {
    name := "RaceTrackGeographicMapCellType",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType",
    super := "GeographicMapCellType",
    interfaces := #[],
    isInterface := false,
    fields := #[("name", JV.null), ("travelCost", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getTravelCost_0", #[], false, m_getTravelCost_0), 
        ("jinit_4", #["String", "int", "int", "int"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RaceTrackGeographicMapCellType


