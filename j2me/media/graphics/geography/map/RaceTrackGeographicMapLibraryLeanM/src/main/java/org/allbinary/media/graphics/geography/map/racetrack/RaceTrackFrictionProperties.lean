-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RaceTrackFrictionProperties

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getRoadFrictionNominator_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "ROAD_FRICTION_NOMINATOR"))


def m_getGroundFrictionNominator_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.getField this "GROUND_FRICTION_NOMINATOR"))


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_roadFriction : JV := (JR.asI (JR.arg jargs 0))
    let mut l_groundFriction : JV := (JR.asI (JR.arg jargs 1))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "ROAD_FRICTION_NOMINATOR" (JR.asI (<- JR.sub (<- JR.callStatic "FrictionData" "getFrictionDenominator_0" #[]) l_roadFriction))
    JR.setField this "GROUND_FRICTION_NOMINATOR" (JR.asI (<- JR.sub (<- JR.callStatic "FrictionData" "getFrictionDenominator_0" #[]) l_groundFriction))
    pure this

initialize JR.registerClass {
    name := "RaceTrackFrictionProperties",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackFrictionProperties",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("ROAD_FRICTION_NOMINATOR", (JV.int 0)), ("GROUND_FRICTION_NOMINATOR", (JV.int 0))],
    statics := #[],
    methods := #[
        ("getRoadFrictionNominator_0", #[], false, m_getRoadFrictionNominator_0), 
        ("getGroundFrictionNominator_0", #[], false, m_getGroundFrictionNominator_0), 
        ("jinit_2", #["int", "int"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RaceTrackFrictionProperties


