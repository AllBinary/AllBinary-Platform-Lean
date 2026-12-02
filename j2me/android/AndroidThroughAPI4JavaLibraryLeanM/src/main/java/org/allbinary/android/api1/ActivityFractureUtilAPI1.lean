-- Generated Code Do Not Modify
-- package org.allbinary.android.api1
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ActivityFractureUtilAPI1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ActivityFractureUtilAPI1" "instance" (<- JR.new "ActivityFractureUtilAPI1" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ActivityFractureUtilAPI1" "instance")


def m_process_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_activity : JV := (JR.arg jargs 0)
    pure JV.null


def m_setFullScreen_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_activity : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.call l_activity "getWindow_0" #[]) "setFlags_2" #[(<- JR.getField (<- JR.getStatic "WindowManager" "LayoutParams") "FLAG_FULLSCREEN"), (<- JR.getField (<- JR.getStatic "WindowManager" "LayoutParams") "FLAG_FULLSCREEN")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActivityFractureUtil" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ActivityFractureUtilAPI1",
    javaName := "org.allbinary.android.api1.ActivityFractureUtilAPI1",
    super := "ActivityFractureUtil",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("process_1", #["Activity"], false, m_process_1), 
        ("setFullScreen_1", #["Activity"], false, m_setFullScreen_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ActivityFractureUtilAPI1


