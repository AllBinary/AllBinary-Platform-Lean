-- Generated Code Do Not Modify
-- package org.allbinary.game.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RTSPlayerGameInputProcessor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rtsPlayerGameInput : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "GameInputProcessor" this #[]
    let _ <- jfields this
    JR.setField this "rtsPlayerGameInput" l_rtsPlayerGameInput
    pure this

initialize JR.registerClass {
    name := "RTSPlayerGameInputProcessor",
    javaName := "org.allbinary.game.input.RTSPlayerGameInputProcessor",
    super := "GameInputProcessor",
    interfaces := #[],
    isInterface := false,
    fields := #[("rtsPlayerGameInput", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_1", #["RTSPlayerGameInput"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RTSPlayerGameInputProcessor


