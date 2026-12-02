-- Generated Code Do Not Modify
-- package org.allbinary.android.input.motion
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ActivityFractureInputUtilFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_SDK_VERSION : JV := (JR.asI (<- JR.call (<- JR.callStatic "AndroidInfoFactory" "getInstance_0" #[]) "getVersion_0" #[]))
    if JR.truth (<- JR.le l_SDK_VERSION (JV.int 4)) then
        return (<- JR.callStatic "ActivityFractureUtilAPI1" "getInstance_0" #[])
    else
        if JR.truth (<- JR.le l_SDK_VERSION (JV.int 15)) then
            return (<- JR.callStatic "ActivityFractureUtilAPI5" "getInstance_0" #[])
        else
            if JR.truth (<- JR.le l_SDK_VERSION (JV.int 16)) then
                return (<- JR.callStatic "ActivityFractureUtilAPI16" "getInstance_0" #[])
            else
                return (<- JR.callStatic "ActivityFractureUtilAPI19" "getInstance_0" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ActivityFractureInputUtilFactory",
    javaName := "org.allbinary.android.input.motion.ActivityFractureInputUtilFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ActivityFractureInputUtilFactory


