-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.unit
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_UnitGameInputProcessor

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_unitLayer : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "GameInputProcessor" this #[]
    let _ <- jfields this
    JR.setField this "unitLayer" l_unitLayer
    pure this

initialize JR.registerClass {
    name := "UnitGameInputProcessor",
    javaName := "org.allbinary.game.layer.unit.UnitGameInputProcessor",
    super := "GameInputProcessor",
    interfaces := #[],
    isInterface := false,
    fields := #[("unitLayer", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_1", #["UnitLayer"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_UnitGameInputProcessor


