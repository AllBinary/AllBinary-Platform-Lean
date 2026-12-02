-- Generated Code Do Not Modify
-- package org.allbinary.android.input.api1
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_VirtualKeyboardAPI1

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onVirtualKeyboardEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_virtualKeyboardEvent : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "VirtualKeyboard" this "onVirtualKeyboardEvent_1" #[l_virtualKeyboardEvent])
    pure JV.null


def m_onEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_eventObject : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "VirtualKeyboard" this "onEvent_1" #[l_eventObject])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_activity : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "VirtualKeyboard" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "VirtualKeyboardAPI1",
    javaName := "org.allbinary.android.input.api1.VirtualKeyboardAPI1",
    super := "VirtualKeyboard",
    interfaces := #["VirtualKeyboardEventListenerInterface"],
    isInterface := false,
    fields := #[],
    statics := #[("MIN_API", (JR.asI (JV.int 1))), ("MAX_API", (JR.asI (JV.int 2)))],
    methods := #[
        ("onVirtualKeyboardEvent_1", #["VirtualKeyboardEvent"], false, m_onVirtualKeyboardEvent_1), 
        ("onEvent_1", #["AllBinaryEventObject"], false, m_onEvent_1), 
        ("jinit_1", #["Activity"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_VirtualKeyboardAPI1


