-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.map.racetrack
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RaceTrackGameFeature

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "RaceTrackGameFeature" "MINI_MAP" (<- JR.new "RaceTrackGameFeature" #[(JV.str "Mini Map")])
    JR.setStatic "RaceTrackGameFeature" "AUTO_FINISH_AI" (<- JR.new "RaceTrackGameFeature" #[(JV.str "Auto Finish AI")])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "GameFeature" this #[l_name]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RaceTrackGameFeature",
    javaName := "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGameFeature",
    super := "GameFeature",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("MINI_MAP", JV.null), ("AUTO_FINISH_AI", JV.null)],
    methods := #[
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RaceTrackGameFeature


