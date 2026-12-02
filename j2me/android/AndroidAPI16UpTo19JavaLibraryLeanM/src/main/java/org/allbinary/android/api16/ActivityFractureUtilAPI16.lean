-- Generated Code Do Not Modify
-- package org.allbinary.android.api16
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ActivityFractureUtilAPI16

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ActivityFractureUtilAPI16" "instance16" (<- JR.new "ActivityFractureUtilAPI16" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ActivityFractureUtilAPI16" "instance16")


def m_setFullScreen_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_activity : JV := (JR.arg jargs 0)
    let mut l_decorView : JV := (<- JR.call (<- JR.call l_activity "getWindow_0" #[]) "getDecorView_0" #[])
    let mut l_visibility : JV := (JR.asI (<- JR.bor (<- JR.getStatic "View" "SYSTEM_UI_FLAG_HIDE_NAVIGATION") (<- JR.getStatic "View" "SYSTEM_UI_FLAG_FULLSCREEN")))
    let _ := (<- JR.call l_decorView "setSystemUiVisibility_1" #[l_visibility])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActivityFractureUtilAPI5" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ActivityFractureUtilAPI16",
    javaName := "org.allbinary.android.api16.ActivityFractureUtilAPI16",
    super := "ActivityFractureUtilAPI5",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance16", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("setFullScreen_1", #["Activity"], false, m_setFullScreen_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ActivityFractureUtilAPI16


