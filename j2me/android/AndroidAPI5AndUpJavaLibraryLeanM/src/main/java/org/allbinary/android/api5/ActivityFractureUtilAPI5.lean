-- Generated Code Do Not Modify
-- package org.allbinary.android.api5
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ActivityFractureUtilAPI5

def jfields (this : JV) : JM JV := do
    JR.setField this "FEATURE_TOUCHSCREEN_MULTITOUCH" (JV.str "android.hardware.touchscreen.multitouch")
    JR.setField this "FEATURE_TOUCHSCREEN" (JV.str "android.hardware.touchscreen")
    JR.setField this "FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT" (JV.str "android.hardware.touchscreen.multitouch.distinct")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ActivityFractureUtilAPI5" "instance5" (<- JR.new "ActivityFractureUtilAPI5" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ActivityFractureUtilAPI5" "instance5")


def m_process_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_activity : JV := (JR.arg jargs 0)
    let mut l_touchScreenFactory : JV := (<- JR.callStatic "TouchScreenFactory" "getInstance_0" #[])
    let mut l_touchScreenTypeFactory : JV := (<- JR.callStatic "TouchScreenTypeFactory" "getInstance_0" #[])
    let _ := (<- JR.call l_touchScreenFactory "setTouch_1" #[(<- JR.call this "isTouch_1" #[l_activity])])
    let _ := (<- JR.call l_touchScreenFactory "setMultiTouch_1" #[(<- JR.call this "isMultiTouch_1" #[l_activity])])
    let _ := (<- JR.call l_touchScreenFactory "setMultiTouchDistinct_1" #[(<- JR.call this "isMultiTouchDistinct_1" #[l_activity])])
    let _ := (<- JR.call l_touchScreenTypeFactory "update_1" #[l_activity])
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(<- JR.call l_touchScreenFactory "toString_0" #[]), this, (<- JR.getField l_commonStrings "PROCESS")])
    pure JV.null


def m_isTouch_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_activity : JV := (JR.arg jargs 0)
    return (<- JR.call this "isFeature_2" #[l_activity, (<- JR.getField this "FEATURE_TOUCHSCREEN")])


def m_isMultiTouch_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_activity : JV := (JR.arg jargs 0)
    return (<- JR.call this "isFeature_2" #[l_activity, (<- JR.getField this "FEATURE_TOUCHSCREEN_MULTITOUCH")])


def m_isMultiTouchDistinct_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_activity : JV := (JR.arg jargs 0)
    return (<- JR.call this "isFeature_2" #[l_activity, (<- JR.getField this "FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT")])


def m_isFeature_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_activity : JV := (JR.arg jargs 0)
    let mut l_property : JV := (JR.arg jargs 1)
    return (<- JR.call (<- JR.call l_activity "getPackageManager_0" #[]) "hasSystemFeature_1" #[l_property])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ActivityFractureUtilAPI1" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ActivityFractureUtilAPI5",
    javaName := "org.allbinary.android.api5.ActivityFractureUtilAPI5",
    super := "ActivityFractureUtilAPI1",
    interfaces := #[],
    isInterface := false,
    fields := #[("FEATURE_TOUCHSCREEN_MULTITOUCH", JV.null), ("FEATURE_TOUCHSCREEN", JV.null), ("FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT", JV.null)],
    statics := #[("instance5", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("process_1", #["Activity"], false, m_process_1), 
        ("isTouch_1", #["Activity"], false, m_isTouch_1), 
        ("isMultiTouch_1", #["Activity"], false, m_isMultiTouch_1), 
        ("isMultiTouchDistinct_1", #["Activity"], false, m_isMultiTouchDistinct_1), 
        ("isFeature_2", #["Activity", "String"], false, m_isFeature_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ActivityFractureUtilAPI5


