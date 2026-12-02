-- Generated Code Do Not Modify
-- package org.allbinary.android.api30
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ActivityFractureUtilAPI30

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ActivityFractureUtilAPI30" "instance30" (<- JR.new "ActivityFractureUtilAPI30" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ActivityFractureUtilAPI30" "instance30")


def m_setFullScreen_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_activity : JV := (JR.arg jargs 0)
    let mut l_window : JV := (<- JR.call l_activity "getWindow_0" #[])
    let mut l_windowInsetsController : JV := (<- JR.callStatic "WindowCompat" "getInsetsController_2" #[l_window, (<- JR.call l_window "getDecorView_0" #[])])
    let _ := (<- JR.call l_windowInsetsController "hide_1" #[(<- JR.call (<- JR.getStatic "WindowInsetsCompat" "Type") "systemBars_0" #[])])
    let _ := (<- JR.call l_windowInsetsController "setSystemBarsBehavior_1" #[(<- JR.getStatic "WindowInsetsControllerCompat" "BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActivityFractureUtilAPI5" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ActivityFractureUtilAPI30",
    javaName := "org.allbinary.android.api30.ActivityFractureUtilAPI30",
    super := "ActivityFractureUtilAPI5",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance30", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("setFullScreen_1", #["Activity"], false, m_setFullScreen_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ActivityFractureUtilAPI30


