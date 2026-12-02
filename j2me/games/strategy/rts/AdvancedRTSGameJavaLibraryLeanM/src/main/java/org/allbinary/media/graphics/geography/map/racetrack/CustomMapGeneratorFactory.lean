-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_CustomMapGeneratorFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_create_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_raceTrackGeographicMap : JV := (JR.arg jargs 0)
    return (<- JR.new "CustomMapGenerator" #[l_raceTrackGeographicMap])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "CustomMapGeneratorBaseFactory" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "CustomMapGeneratorFactory",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorFactory",
    super := "CustomMapGeneratorBaseFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("create_1", #["RaceTrackGeographicMap"], false, m_create_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_CustomMapGeneratorFactory


