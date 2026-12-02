-- Generated Code Do Not Modify
-- package org.allbinary.game.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ScrollMapGameInputProcessor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_scrollMapPlayerGameInput : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "GameInputProcessor" this #[]
    let _ <- jfields this
    JR.setField this "scrollMapPlayerGameInput" l_scrollMapPlayerGameInput
    pure this

initialize JR.registerClass {
    name := "ScrollMapGameInputProcessor",
    javaName := "org.allbinary.game.input.ScrollMapGameInputProcessor",
    super := "GameInputProcessor",
    interfaces := #[],
    isInterface := false,
    fields := #[("scrollMapPlayerGameInput", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_1", #["ScrollMapPlayerGameInput"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ScrollMapGameInputProcessor


