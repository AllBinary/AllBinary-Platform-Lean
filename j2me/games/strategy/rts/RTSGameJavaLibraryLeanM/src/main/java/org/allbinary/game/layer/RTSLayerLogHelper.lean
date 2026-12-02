-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_RTSLayerLogHelper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "RTSLayerLogHelper" "instance" (<- JR.new "RTSLayerLogHelper" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "RTSLayerLogHelper" "instance")


def m_setClosestGeographicMapCellHistory_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_pathsList : JV := (JR.arg jargs 1)
    pure JV.null


def m_trackTo_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_nextUnvisitedPathGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let mut l_dx : JV := (JR.asI (JR.arg jargs 2))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 3))
    let mut l_reason : JV := (JR.arg jargs 4)
    pure JV.null


def m_turnTo_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_dx : JV := (JR.asI (JR.arg jargs 1))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 2))
    let mut l_angleInfo : JV := (JR.arg jargs 3)
    let mut l_angle : JV := (JR.asI (JR.arg jargs 4))
    let mut l_movementAngle : JV := (JR.arg jargs 5)
    let mut l_evading : JV := (JR.arg jargs 6)
    let mut l_targetAngle : JV := (JR.asI (JR.arg jargs 7))
    pure JV.null


def m_doneMoving_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    pure JV.null


def m_closeEnough_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    pure JV.null


def m_movingLeft_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    pure JV.null


def m_movingRight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    pure JV.null


def m_movingUp_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    pure JV.null


def m_movingDown_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    pure JV.null


def m_currentMoveEnded_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    pure JV.null


def m_evade_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    pure JV.null


def m_rotateLeft_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    pure JV.null


def m_rotateRight_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    pure JV.null


def m_handle_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_movementAngle : JV := (JR.arg jargs 1)
    pure JV.null


def m_noRotation_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    pure JV.null


def m_notOnPath_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellHistory : JV := (JR.arg jargs 1)
    let mut l_currentGeographicMapCellPosition : JV := (JR.arg jargs 2)
    let mut l_pathList : JV := (JR.arg jargs 3)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "RTSLayerLogHelper",
    javaName := "org.allbinary.game.layer.RTSLayerLogHelper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("setClosestGeographicMapCellHistory_2", #["PathFindingLayerInterface", "BasicArrayList"], false, m_setClosestGeographicMapCellHistory_2), 
        ("trackTo_5", #["PathFindingLayerInterface", "GeographicMapCellPosition", "int", "int", "String"], false, m_trackTo_5), 
        ("turnTo_8", #["PathFindingLayerInterface", "int", "int", "AngleInfo", "int", "NamedAngle", "boolean", "int"], false, m_turnTo_8), 
        ("doneMoving_1", #["PathFindingLayerInterface"], false, m_doneMoving_1), 
        ("closeEnough_1", #["PathFindingLayerInterface"], false, m_closeEnough_1), 
        ("movingLeft_1", #["PathFindingLayerInterface"], false, m_movingLeft_1), 
        ("movingRight_1", #["PathFindingLayerInterface"], false, m_movingRight_1), 
        ("movingUp_1", #["PathFindingLayerInterface"], false, m_movingUp_1), 
        ("movingDown_1", #["PathFindingLayerInterface"], false, m_movingDown_1), 
        ("currentMoveEnded_1", #["PathFindingLayerInterface"], false, m_currentMoveEnded_1), 
        ("evade_1", #["PathFindingLayerInterface"], false, m_evade_1), 
        ("rotateLeft_1", #["PathFindingLayerInterface"], false, m_rotateLeft_1), 
        ("rotateRight_1", #["PathFindingLayerInterface"], false, m_rotateRight_1), 
        ("handle_2", #["PathFindingLayerInterface", "NamedAngle"], false, m_handle_2), 
        ("noRotation_1", #["PathFindingLayerInterface"], false, m_noRotation_1), 
        ("notOnPath_4", #["PathFindingLayerInterface", "GeographicMapCellHistory", "GeographicMapCellPosition", "BasicArrayList"], false, m_notOnPath_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_RTSLayerLogHelper


