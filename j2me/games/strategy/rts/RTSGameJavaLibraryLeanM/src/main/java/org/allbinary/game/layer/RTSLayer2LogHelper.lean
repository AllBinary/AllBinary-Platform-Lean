-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RTSLayer2LogHelper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "RTSLayer2LogHelper" "instance" (<- JR.new "RTSLayer2LogHelper" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "RTSLayer2LogHelper" "instance")


def m_steeringUp_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingLayerInterface : JV := (JR.arg jargs 0)
    pure JV.null


def m_steeringFireOrStop_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingLayerInterface : JV := (JR.arg jargs 0)
    pure JV.null


def m_buildingAbove_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingLayerInterface : JV := (JR.arg jargs 0)
    pure JV.null


def m_buildingChaseLeft_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingLayerInterface : JV := (JR.arg jargs 0)
    let mut l_angle : JV := (JR.asI (JR.arg jargs 1))
    pure JV.null


def m_buildingChaseRight_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingLayerInterface : JV := (JR.arg jargs 0)
    let mut l_angle : JV := (JR.asI (JR.arg jargs 1))
    pure JV.null


def m_buildingDown_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingLayerInterface : JV := (JR.arg jargs 0)
    pure JV.null


def m_buildingChaseDown_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingLayerInterface : JV := (JR.arg jargs 0)
    let mut l_angle : JV := (JR.asI (JR.arg jargs 1))
    pure JV.null


def m_buildingChaseUp_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_pathFindingLayerInterface : JV := (JR.arg jargs 0)
    let mut l_angle : JV := (JR.asI (JR.arg jargs 1))
    pure JV.null


def m_buildingLeft_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_buildingRight_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RTSLayer2LogHelper",
    javaName := "org.allbinary.game.layer.RTSLayer2LogHelper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("steeringUp_1", #["PathFindingLayerInterface"], false, m_steeringUp_1), 
        ("steeringFireOrStop_1", #["PathFindingLayerInterface"], false, m_steeringFireOrStop_1), 
        ("buildingAbove_1", #["PathFindingLayerInterface"], false, m_buildingAbove_1), 
        ("buildingChaseLeft_2", #["PathFindingLayerInterface", "int"], false, m_buildingChaseLeft_2), 
        ("buildingChaseRight_2", #["PathFindingLayerInterface", "int"], false, m_buildingChaseRight_2), 
        ("buildingDown_1", #["PathFindingLayerInterface"], false, m_buildingDown_1), 
        ("buildingChaseDown_2", #["PathFindingLayerInterface", "int"], false, m_buildingChaseDown_2), 
        ("buildingChaseUp_2", #["PathFindingLayerInterface", "int"], false, m_buildingChaseUp_2), 
        ("buildingLeft_0", #[], false, m_buildingLeft_0), 
        ("buildingRight_0", #[], false, m_buildingRight_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RTSLayer2LogHelper


