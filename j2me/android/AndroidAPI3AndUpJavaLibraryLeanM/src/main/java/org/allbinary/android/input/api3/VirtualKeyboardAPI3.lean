-- Generated Code Do Not Modify
-- package org.allbinary.android.input.api3
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_VirtualKeyboardAPI3

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "VirtualKeyboardAPI3" "MAX_API" (JR.asI (<- JR.getStatic "Integer" "MAX_VALUE"))
    pure JV.null


def m_onEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_eventObject : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "ForcedLogUtil" "log_2" #[(<- JR.getField (<- JR.callStatic "EventStrings" "getInstance_0" #[]) "PERFORMANCE_MESSAGE"), this])
    pure JV.null


def m_onVirtualKeyboardEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_virtualKeyboardEvent : JV := (JR.arg jargs 0)
    let mut l_isShow : JV := (<- JR.call l_virtualKeyboardEvent "getSource_0" #[])
    if JR.truth (<- JR.call l_isShow "booleanValue_0" #[]) then
        let _ := (<- JR.call this "showVirtualKeyboard_0" #[])
        pure ()
    else
        let _ := (<- JR.call this "hideVirtualKeyboard_0" #[])
        pure ()
    pure JV.null


def m_forceHide_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "hideVirtualKeyboard_0" #[])
    pure JV.null


def m_hide_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.getField this "virtualKeyboard") then
        let _ := (<- JR.call this "forceHide_0" #[])
        pure ()
    pure JV.null


def m_showVirtualKeyboard_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "activity") "runOnUiThread_1" #[(<- JR.getField this "showVirtualKeyboardRunnable")])
    JR.setField this "virtualKeyboard" (JV.bool true)
    pure JV.null


def m_hideVirtualKeyboard_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "activity") "runOnUiThread_1" #[(<- JR.getField this "hideVirtualKeyboardRunnable")])
    JR.setField this "virtualKeyboard" (JV.bool false)
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_activity : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "VirtualKeyboard" this #[]
    let _ <- jfields this
    JR.setField this "activity" l_activity
    JR.setField this "showVirtualKeyboardRunnable" (<- JR.new "ShowVirtualKeyboardRunnable" #[(<- JR.getField this "activity")])
    JR.setField this "hideVirtualKeyboardRunnable" (<- JR.new "HideVirtualKeyboardRunnable" #[(<- JR.getField this "activity")])
    let mut l_virtualKeyboardEventHandler : JV := (<- JR.callStatic "VirtualKeyboardEventHandler" "getInstance_0" #[])
    let _ := (<- JR.call l_virtualKeyboardEventHandler "removeAllListeners_0" #[])
    let _ := (<- JR.call l_virtualKeyboardEventHandler "addListenerInterface_1" #[this])
    pure this

initialize JR.registerClass {
    name := "VirtualKeyboardAPI3",
    javaName := "org.allbinary.android.input.api3.VirtualKeyboardAPI3",
    super := "VirtualKeyboard",
    interfaces := #["VirtualKeyboardEventListenerInterface"],
    isInterface := false,
    fields := #[("virtualKeyboard", (JV.bool false)), ("activity", JV.null), ("showVirtualKeyboardRunnable", JV.null), ("hideVirtualKeyboardRunnable", JV.null)],
    statics := #[("MAX_API", (JV.int 0)), ("MIN_API", (JR.asI (JV.int 3)))],
    methods := #[
        ("onEvent_1", #["AllBinaryEventObject"], false, m_onEvent_1), 
        ("onVirtualKeyboardEvent_1", #["VirtualKeyboardEvent"], false, m_onVirtualKeyboardEvent_1), 
        ("forceHide_0", #[], false, m_forceHide_0), 
        ("hide_0", #[], false, m_hide_0), 
        ("showVirtualKeyboard_0", #[], false, m_showVirtualKeyboard_0), 
        ("hideVirtualKeyboard_0", #[], false, m_hideVirtualKeyboard_0), 
        ("jinit_1", #["Activity"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_VirtualKeyboardAPI3


