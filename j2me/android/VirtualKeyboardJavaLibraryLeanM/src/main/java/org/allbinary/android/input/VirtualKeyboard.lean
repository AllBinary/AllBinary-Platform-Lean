-- Generated Code Do Not Modify
-- package org.allbinary.android.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_VirtualKeyboard

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "VirtualKeyboard" "NULL_VIRTUAL_KEYBOARD" (<- JR.new "VirtualKeyboard" #[])
    pure JV.null


def m_onEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_eventObject : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "ForcedLogUtil" "log_2" #[(<- JR.getField (<- JR.callStatic "EventStrings" "getInstance_0" #[]) "PERFORMANCE_MESSAGE"), this])
    pure JV.null


def m_onVirtualKeyboardEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_virtualKeyboardEvent : JV := (JR.arg jargs 0)
    pure JV.null


def m_forceHide_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_hide_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "VirtualKeyboard",
    javaName := "org.allbinary.android.input.VirtualKeyboard",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("NULL_VIRTUAL_KEYBOARD", JV.null)],
    methods := #[
        ("onEvent_1", #["AllBinaryEventObject"], false, m_onEvent_1), 
        ("onVirtualKeyboardEvent_1", #["VirtualKeyboardEvent"], false, m_onVirtualKeyboardEvent_1), 
        ("forceHide_0", #[], false, m_forceHide_0), 
        ("hide_0", #[], false, m_hide_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_VirtualKeyboard


