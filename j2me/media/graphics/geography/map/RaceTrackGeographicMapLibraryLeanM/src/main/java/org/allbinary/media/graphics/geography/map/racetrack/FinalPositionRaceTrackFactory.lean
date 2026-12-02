-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_FinalPositionRaceTrackFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "FinalPositionRaceTrackFactory" "index" (JR.asI (<- JR.getStatic "FinalPositionRaceTrackFactory" "FIRST_POSITION"))
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    let jtemp1 : JV := (<- JR.getStatic "FinalPositionRaceTrackFactory" "index")
    JR.setStatic "FinalPositionRaceTrackFactory" "index" (JR.inc jtemp1)
    return (JR.asI jtemp1)


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setStatic "FinalPositionRaceTrackFactory" "index" (JR.asI (<- JR.getStatic "FinalPositionRaceTrackFactory" "FIRST_POSITION"))
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "FinalPositionRaceTrackFactory",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.FinalPositionRaceTrackFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("FIRST_POSITION", (JR.asI (JV.int 1))), ("index", (JV.int 0))],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("reset_0", #[], true, m_reset_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_FinalPositionRaceTrackFactory


