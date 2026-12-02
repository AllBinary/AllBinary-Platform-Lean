-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_NullRTSLayer

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "NullRTSLayer" "NULL_RTS_LAYER" (<- JR.new "NullRTSLayer" #[])
    pure JV.null


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_processInput_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_layerManager : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_initInputProcessors_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getGameNotificationHud_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getCurrentScrollSelectionForm_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_setCurrentScrollSelectionForm_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_currentScrollSelectionForm : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_getBuildingScrollSelectionForm_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getPlayerGameInput_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_onEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_eventObject : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_onDestroyed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_destroyedEvent : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_processTick_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryLayerManager : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_getCapital_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getRTSFormInput_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callStatic "NullRTSFormInputFactory" "getInstance_0" #[])


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_sound : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_getPlayerOwnedRTSLayers_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_implmentsArtificialIntelligenceCompositeInterface_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "NullPathFindingLayer" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "NullRTSLayer",
    javaName := "org.allbinary.game.layer.NullRTSLayer",
    super := "NullPathFindingLayer",
    interfaces := #["RTSPlayerLayerInterface"],
    isInterface := false,
    fields := #[],
    statics := #[("NULL_RTS_LAYER", JV.null)],
    methods := #[
        ("getName_0", #[], false, m_getName_0), 
        ("processInput_1", #["AllBinaryLayerManager"], false, m_processInput_1), 
        ("initInputProcessors_0", #[], false, m_initInputProcessors_0), 
        ("getGameNotificationHud_0", #[], false, m_getGameNotificationHud_0), 
        ("getCurrentScrollSelectionForm_0", #[], false, m_getCurrentScrollSelectionForm_0), 
        ("setCurrentScrollSelectionForm_1", #["ScrollSelectionForm"], false, m_setCurrentScrollSelectionForm_1), 
        ("getBuildingScrollSelectionForm_0", #[], false, m_getBuildingScrollSelectionForm_0), 
        ("getPlayerGameInput_0", #[], false, m_getPlayerGameInput_0), 
        ("onEvent_1", #["AllBinaryEventObject"], false, m_onEvent_1), 
        ("onDestroyed_1", #["DestroyedEvent"], false, m_onDestroyed_1), 
        ("processTick_1", #["AllBinaryLayerManager"], false, m_processTick_1), 
        ("getCapital_0", #[], false, m_getCapital_0), 
        ("getRTSFormInput_0", #[], false, m_getRTSFormInput_0), 
        ("add_1", #["Sound"], false, m_add_1), 
        ("getPlayerOwnedRTSLayers_0", #[], false, m_getPlayerOwnedRTSLayers_0), 
        ("implmentsArtificialIntelligenceCompositeInterface_0", #[], false, m_implmentsArtificialIntelligenceCompositeInterface_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_NullRTSLayer


