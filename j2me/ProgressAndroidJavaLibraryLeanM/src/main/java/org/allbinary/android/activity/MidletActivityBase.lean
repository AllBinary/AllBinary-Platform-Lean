-- Generated Code Do Not Modify
-- package org.allbinary.android.activity
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_MidletActivityBase

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onGameFeatureChange_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameFeatureEvent : JV := (JR.arg jargs 0)
    pure JV.null


def m_onEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_eventObject : JV := (JR.arg jargs 0)
    pure JV.null


def m_onGameInitialized_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameInitializedEvent : JV := (JR.arg jargs 0)
    pure JV.null


def m_onSetProgress_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    let mut l_text : JV := (JR.arg jargs 1)
    pure JV.null


def m_onDismissProgress_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationSequence : JV := (JR.arg jargs 0)
    pure JV.null


def m_onShowProgress_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_indeterminate : JV := (JR.arg jargs 0)
    let mut l_animationSequence : JV := (JR.arg jargs 1)
    pure JV.null


def m_getRootView_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getView_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_setKeyInputView_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyInputView : JV := (JR.arg jargs 0)
    pure JV.null


def m_onGenericMotionEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_event : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Activity" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "MidletActivityBase",
    javaName := "org.allbinary.android.activity.MidletActivityBase",
    super := "Activity",
    interfaces := #["GameFeatureListenerInterface", "GameInitializedListenerInterface", "SimpleProgressActivityInterface", "KeyInputViewCompositeInterface", "GenericMotionEventVerifyInterface"],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("onGameFeatureChange_1", #["GameFeatureEvent"], false, m_onGameFeatureChange_1), 
        ("onEvent_1", #["AllBinaryEventObject"], false, m_onEvent_1), 
        ("onGameInitialized_1", #["GameInitializedEvent"], false, m_onGameInitialized_1), 
        ("onSetProgress_2", #["int", "String"], false, m_onSetProgress_2), 
        ("onDismissProgress_1", #["intArr"], false, m_onDismissProgress_1), 
        ("onShowProgress_2", #["boolean", "intArr"], false, m_onShowProgress_2), 
        ("getRootView_0", #[], false, m_getRootView_0), 
        ("getView_0", #[], false, m_getView_0), 
        ("setKeyInputView_1", #["View"], false, m_setKeyInputView_1), 
        ("onGenericMotionEvent_1", #["MotionEvent"], false, m_onGenericMotionEvent_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_MidletActivityBase


