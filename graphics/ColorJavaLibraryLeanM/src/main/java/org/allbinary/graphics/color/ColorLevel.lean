-- Generated Code Do Not Modify
-- package org.allbinary.graphics.color
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ColorLevel

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ColorLevel",
    javaName := "org.allbinary.graphics.color.ColorLevel",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("COLOR_MASK", (JR.asI (JV.int (JR.wrapI 0x00FFFFFF)))), ("MIN", (JR.asI (JV.int (JR.wrapI 0x44)))), ("AVG", (JR.asI (JV.int (JR.wrapI 0x77)))), ("LIGHT", (JR.asI (JV.int (JR.wrapI 0xAA)))), ("HIGH", (JR.asI (JV.int (JR.wrapI 0xEE))))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ColorLevel


