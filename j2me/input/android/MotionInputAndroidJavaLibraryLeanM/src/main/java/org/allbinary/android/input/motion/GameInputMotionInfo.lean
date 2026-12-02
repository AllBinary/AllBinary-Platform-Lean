-- Generated Code Do Not Modify
-- package org.allbinary.android.input.motion
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GameInputMotionInfo

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_maxApi : JV := (JR.asI (JR.arg jargs 0))
    let mut l_maxPointers : JV := (JR.asI (JR.arg jargs 1))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "MAX_API" (JR.asI l_maxApi)
    JR.setField this "MAX_POINTERS" (JR.asI l_maxPointers)
    pure this

initialize JR.registerClass {
    name := "GameInputMotionInfo",
    javaName := "org.allbinary.android.input.motion.GameInputMotionInfo",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("MAX_API", (JV.int 0)), ("MAX_POINTERS", (JV.int 0))],
    statics := #[],
    methods := #[
        ("jinit_2", #["int", "int"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GameInputMotionInfo


