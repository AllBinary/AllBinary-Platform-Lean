-- Generated Code Do Not Modify
-- package org.allbinary.android.activity
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NullKeyInputViewComposite

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "NullKeyInputViewComposite" "NULL_KEY_INPUT_VIEW_COMPOSITE" (<- JR.new "NullKeyInputViewComposite" #[])
    pure JV.null


def m_setKeyInputView_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyInputView : JV := (JR.arg jargs 0)
    pure JV.null


def m_getRootView_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getView_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_runOnUiThread_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_action : JV := (JR.arg jargs 0)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "NullKeyInputViewComposite",
    javaName := "org.allbinary.android.activity.NullKeyInputViewComposite",
    super := "Object",
    interfaces := #["KeyInputViewCompositeInterface"],
    isInterface := false,
    fields := #[],
    statics := #[("NULL_KEY_INPUT_VIEW_COMPOSITE", JV.null)],
    methods := #[
        ("setKeyInputView_1", #["View"], false, m_setKeyInputView_1), 
        ("getRootView_0", #[], false, m_getRootView_0), 
        ("getView_0", #[], false, m_getView_0), 
        ("runOnUiThread_1", #["Runnable"], false, m_runOnUiThread_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NullKeyInputViewComposite


