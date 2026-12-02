-- Generated Code Do Not Modify
-- package org.allbinary.game.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_SelectedRTSLayersPlayerGameInputProcessor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_selectedRTSLayersPlayerGameInput : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "GameInputProcessor" this #[]
    let _ <- jfields this
    JR.setField this "selectedRTSLayersPlayerGameInput" l_selectedRTSLayersPlayerGameInput
    pure this

initialize JR.registerClass {
    name := "SelectedRTSLayersPlayerGameInputProcessor",
    javaName := "org.allbinary.game.input.SelectedRTSLayersPlayerGameInputProcessor",
    super := "GameInputProcessor",
    interfaces := #[],
    isInterface := false,
    fields := #[("selectedRTSLayersPlayerGameInput", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_1", #["SelectedRTSLayersPlayerGameInput"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_SelectedRTSLayersPlayerGameInputProcessor


