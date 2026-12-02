-- Generated Code Do Not Modify
-- package org.allbinary.android.input.motion.api1
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GameInputMotionInfoAPI1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GameInputMotionInfoAPI1" "instance" (<- JR.new "GameInputMotionInfoAPI1" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GameInputMotionInfoAPI1" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GameInputMotionInfo" this #[(JV.int 4), (JV.int 1)]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GameInputMotionInfoAPI1",
    javaName := "org.allbinary.android.input.motion.api1.GameInputMotionInfoAPI1",
    super := "GameInputMotionInfo",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GameInputMotionInfoAPI1


