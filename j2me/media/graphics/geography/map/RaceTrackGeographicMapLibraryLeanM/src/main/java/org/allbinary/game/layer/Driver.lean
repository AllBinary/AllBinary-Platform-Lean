-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Driver

def jfields (this : JV) : JM JV := do
    JR.setField this "turnSpeed" (<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[(JV.int 0)])
    JR.setField this "trackPathSelectionSkill" (<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[(JV.int 0)])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "Driver" "NULL_DRIVER" (<- JR.new "Driver" #[(<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[(JV.int 0)]), (<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[(JV.int 0)]), (<- JR.new "Aggression" #[(<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[(JV.int 0)]), (<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[(JV.int 0)]), (<- JR.call (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[]) "getAt_1" #[(JV.int 0)])])])
    pure JV.null


def m_getTurnSpeed_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "turnSpeed")


def m_setTurnSpeed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_turnSpeed : JV := (JR.arg jargs 0)
    JR.setField this "turnSpeed" l_turnSpeed
    pure JV.null


def m_getTrackPathSelectionSkill_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "trackPathSelectionSkill")


def m_setTrackPathSelectionSkill_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_trackPathSelectionSkill : JV := (JR.arg jargs 0)
    JR.setField this "trackPathSelectionSkill" l_trackPathSelectionSkill
    pure JV.null


def m_getAggression_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "aggression")


def m_setAggression_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_aggression : JV := (JR.arg jargs 0)
    JR.setField this "aggression" l_aggression
    pure JV.null


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_turnSpeed : JV := (JR.arg jargs 0)
    let mut l_trackPathSelectionSkill : JV := (JR.arg jargs 1)
    let mut l_aggression : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let _ := (<- JR.call this "setTurnSpeed_1" #[l_turnSpeed])
    let _ := (<- JR.call this "setTrackPathSelectionSkill_1" #[l_trackPathSelectionSkill])
    JR.setField this "aggression" l_aggression
    pure this

initialize JR.registerClass {
    name := "Driver",
    javaName := "org.allbinary.game.layer.Driver",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("turnSpeed", JV.null), ("trackPathSelectionSkill", JV.null), ("aggression", JV.null)],
    statics := #[("NULL_DRIVER", JV.null)],
    methods := #[
        ("getTurnSpeed_0", #[], false, m_getTurnSpeed_0), 
        ("setTurnSpeed_1", #["Integer"], false, m_setTurnSpeed_1), 
        ("getTrackPathSelectionSkill_0", #[], false, m_getTrackPathSelectionSkill_0), 
        ("setTrackPathSelectionSkill_1", #["Integer"], false, m_setTrackPathSelectionSkill_1), 
        ("getAggression_0", #[], false, m_getAggression_0), 
        ("setAggression_1", #["Aggression"], false, m_setAggression_1), 
        ("jinit_3", #["Integer", "Integer", "Aggression"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Driver


