-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_AdvancedRTSProperties

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_createPropertiesSimulated_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "AdvancedRTSProperties" #[(<- JR.getStatic "NoShakeAnimationListener" "NO_SHAKE_ANIMATION_LISTENER"), (<- JR.getStatic "AllBinaryNoVibration" "NO_VIBRATION"), (JV.int 0), (<- JR.new "WaypointBehaviorBase" #[])])


def m_createProperties_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "AdvancedRTSProperties" #[(<- JR.callStatic "ShakeAnimationListenerFactory" "getInstance_0" #[]), (<- JR.callStatic "AllBinaryVibration" "getInstance_0" #[]), (<- JR.mul (<- JR.call (<- JR.call (<- JR.getField (<- JR.callStatic "GameConfigurationCentral" "getInstance_0" #[]) "VIBRATION") "getValue_0" #[]) "intValue_0" #[]) (JV.int 100)), (<- JR.new "WaypointBehaviorBase" #[])])


def jinit_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_shakeListener : JV := (JR.arg jargs 0)
    let mut l_vibration : JV := (JR.arg jargs 1)
    let mut l_duration : JV := (JR.asI (JR.arg jargs 2))
    let mut l_waypointBehaviorBase : JV := (JR.arg jargs 3)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "shakeListener" l_shakeListener
    JR.setField this "vibration" l_vibration
    JR.setField this "duration" (JR.asI l_duration)
    JR.setField this "waypointBehaviorBase" l_waypointBehaviorBase
    pure this

initialize JR.registerClass {
    name := "AdvancedRTSProperties",
    javaName := "org.allbinary.game.layer.AdvancedRTSProperties",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("shakeListener", JV.null), ("vibration", JV.null), ("duration", (JV.int 0)), ("waypointBehaviorBase", JV.null)],
    statics := #[],
    methods := #[
        ("createPropertiesSimulated_0", #[], true, m_createPropertiesSimulated_0), 
        ("createProperties_0", #[], true, m_createProperties_0), 
        ("jinit_4", #["ShakeAnimationListener", "AllBinaryVibrationME", "int", "TickableInterface"], false, jinit_4)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_AdvancedRTSProperties


