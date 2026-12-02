-- Generated Code Do Not Modify
-- package org.allbinary.android.input
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_VirtualKeyboardFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "VirtualKeyboardFactory" "virtualKeyboard" (<- JR.getStatic "VirtualKeyboard" "NULL_VIRTUAL_KEYBOARD")
    pure JV.null


def m_init_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_activity : JV := (JR.arg jargs 0)
    let mut l_SDK_VERSION : JV := (JR.asI (<- JR.call (<- JR.callStatic "AndroidInfoFactory" "getInstance_0" #[]) "getVersion_0" #[]))
    if JR.truth (<- JR.le l_SDK_VERSION (JV.int 2)) then
        JR.setStatic "VirtualKeyboardFactory" "virtualKeyboard" (<- JR.new "VirtualKeyboardAPI1" #[l_activity])
        pure ()
    else
        JR.setStatic "VirtualKeyboardFactory" "virtualKeyboard" (<- JR.new "VirtualKeyboardAPI3" #[l_activity])
        pure ()
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "VirtualKeyboardFactory" "virtualKeyboard")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "VirtualKeyboardFactory",
    javaName := "org.allbinary.android.input.VirtualKeyboardFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("virtualKeyboard", JV.null)],
    methods := #[
        ("init_1", #["Activity"], true, m_init_1), 
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_VirtualKeyboardFactory


