-- Generated Code Do Not Modify
-- package org.allbinary.input.motion.button
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TouchScreenTypeFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TouchScreenTypeFactory" "instance" (<- JR.new "TouchScreenTypeFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TouchScreenTypeFactory" "instance")


def m_update_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_activity : JV := (JR.arg jargs 0)
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let mut l_touchScreenFactory : JV := (<- JR.callStatic "TouchScreenFactory" "getInstance_0" #[])
    let mut l_touchScreenTypesFactory : JV := (<- JR.callStatic "TouchScreenTypesFactory" "getInstance_0" #[])
    let mut l_configuration : JV := (<- JR.call (<- JR.call l_activity "getResources_0" #[]) "getConfiguration_0" #[])
    let mut l_touchScreen : JV := (JR.asI (<- JR.getField l_configuration "touchscreen"))
    if JR.truth (<- JR.eq l_touchScreen (<- JR.getStatic "Configuration" "TOUCHSCREEN_FINGER")) then
        let _ := (<- JR.call l_touchScreenFactory "setTouchScreenType_1" #[(<- JR.getField l_touchScreenTypesFactory "FINGER")])
        if JR.truth (JR.not (<- JR.call l_touchScreenFactory "isTouch_0" #[])) then
            let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(JV.str "Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it"), this, (<- JR.getField l_commonStrings "PROCESS")])
            let _ := (<- JR.call l_touchScreenFactory "setTouch_1" #[(JV.bool true)])
            pure ()
        pure ()
    else
        if JR.truth (<- JR.eq l_touchScreen (<- JR.getStatic "Configuration" "TOUCHSCREEN_STYLUS")) then
            let _ := (<- JR.call l_touchScreenFactory "setTouchScreenType_1" #[(<- JR.getField l_touchScreenTypesFactory "STYLUS")])
            if JR.truth (JR.not (<- JR.call l_touchScreenFactory "isTouch_0" #[])) then
                let _ := (<- JR.callStatic "PreLogUtil" "put_3" #[(JV.str "Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it"), this, (<- JR.getField l_commonStrings "PROCESS")])
                let _ := (<- JR.call l_touchScreenFactory "setTouch_1" #[(JV.bool true)])
                pure ()
            pure ()
        else
            if JR.truth (<- JR.eq l_touchScreen (<- JR.getStatic "Configuration" "TOUCHSCREEN_NOTOUCH")) then
                let _ := (<- JR.call l_touchScreenFactory "setTouchScreenType_1" #[(<- JR.getField l_touchScreenTypesFactory "NOTOUCH")])
                pure ()
            else
                if JR.truth (<- JR.eq l_touchScreen (<- JR.getStatic "Configuration" "TOUCHSCREEN_UNDEFINED")) then
                    let _ := (<- JR.call l_touchScreenFactory "setTouchScreenType_1" #[(<- JR.getField l_touchScreenTypesFactory "UNDEFINED")])
                    pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TouchScreenTypeFactory",
    javaName := "org.allbinary.input.motion.button.TouchScreenTypeFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("update_1", #["Activity"], false, m_update_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TouchScreenTypeFactory


