-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.waypoint
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_Waypoint2LogHelper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "Waypoint2LogHelper" "instance" (<- JR.new "Waypoint2LogHelper" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "Waypoint2LogHelper" "instance")


def m_initRange_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_closeRange : JV := (JR.asI (JR.arg jargs 1))
    let mut l_sensorRange : JV := (JR.asI (JR.arg jargs 2))
    pure JV.null


def m_processPossibleTarget_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_unitWaypointBehavior2 : JV := (JR.arg jargs 1)
    let mut l_layerInterface : JV := (JR.arg jargs 2)
    let mut l_anotherTargetDistance : JV := (JR.asI (JR.arg jargs 3))
    let mut l_isShorterThanCurrentTargetDistance : JV := (JR.arg jargs 4)
    let mut l_isCurrentTargetDestroyed : JV := (JR.arg jargs 5)
    pure JV.null


def m_processSetTarget_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_unitWaypointBehavior2 : JV := (JR.arg jargs 1)
    let mut l_layerInterface : JV := (JR.arg jargs 2)
    let mut l_anotherTargetDistance : JV := (JR.asI (JR.arg jargs 3))
    pure JV.null


def m_processPossibleTargetCloser_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_unitWaypointBehavior2 : JV := (JR.arg jargs 1)
    let mut l_layerInterface : JV := (JR.arg jargs 2)
    let mut l_anotherTargetDistance : JV := (JR.asI (JR.arg jargs 3))
    pure JV.null


def m_setTarget_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_unitWaypointBehavior2 : JV := (JR.arg jargs 1)
    let mut l_layerInterface : JV := (JR.arg jargs 2)
    let mut l_anotherTargetDistance : JV := (JR.asI (JR.arg jargs 3))
    pure JV.null


def m_setTargetPath_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    pure JV.null


def m_setTargetPathIgnoreNewPath_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_unitWaypointBehavior2 : JV := (JR.arg jargs 1)
    pure JV.null


def m_processWaypoint_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_unitWaypointBehavior2 : JV := (JR.arg jargs 1)
    let mut l_targetLayer : JV := (JR.arg jargs 2)
    let mut l_size : JV := (JR.asI (JR.arg jargs 3))
    pure JV.null


def m_processWaypointTracked_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_unitWaypointBehavior2 : JV := (JR.arg jargs 1)
    pure JV.null


def m_processWaypointTrackedVisit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 1)
    pure JV.null


def m_processWaypointTrackedWithoutProgress_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_reason : JV := (JR.arg jargs 1)
    pure JV.null


def m_wander_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    pure JV.null


def m_targetDestroyed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    pure JV.null


def m_processTargeting_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_dx : JV := (JR.asI (JR.arg jargs 1))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 2))
    pure JV.null


def m_processTargetingNonWayPoint_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_dx : JV := (JR.asI (JR.arg jargs 1))
    let mut l_dy : JV := (JR.asI (JR.arg jargs 2))
    pure JV.null


def m_removeWaypoint_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_unitWaypointBehavior2 : JV := (JR.arg jargs 1)
    let mut l_waypointLayer : JV := (JR.arg jargs 2)
    let mut l_reason : JV := (JR.arg jargs 3)
    pure JV.null


def m_removeWaypointList_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_unitWaypointBehavior2 : JV := (JR.arg jargs 1)
    let mut l_list : JV := (JR.arg jargs 2)
    pure JV.null


def m_removeWaypointClear_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    pure JV.null


def m_clearTarget_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    pure JV.null


def m_addWaypointFromUser_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_advancedRTSGameLayer : JV := (JR.arg jargs 1)
    pure JV.null


def m_targetMovedSoRetarget_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "Waypoint2LogHelper",
    javaName := "org.allbinary.game.layer.waypoint.Waypoint2LogHelper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("initRange_3", #["PathFindingLayerInterface", "int", "int"], false, m_initRange_3), 
        ("processPossibleTarget_6", #["PathFindingLayerInterface", "WaypointBehaviorBase", "PathFindingLayerInterface", "int", "boolean", "boolean"], false, m_processPossibleTarget_6), 
        ("processSetTarget_4", #["PathFindingLayerInterface", "WaypointBehaviorBase", "PathFindingLayerInterface", "int"], false, m_processSetTarget_4), 
        ("processPossibleTargetCloser_4", #["PathFindingLayerInterface", "WaypointBehaviorBase", "PathFindingLayerInterface", "int"], false, m_processPossibleTargetCloser_4), 
        ("setTarget_4", #["PathFindingLayerInterface", "WaypointBehaviorBase", "PathFindingLayerInterface", "int"], false, m_setTarget_4), 
        ("setTargetPath_1", #["PathFindingLayerInterface"], false, m_setTargetPath_1), 
        ("setTargetPathIgnoreNewPath_2", #["PathFindingLayerInterface", "WaypointBehaviorBase"], false, m_setTargetPathIgnoreNewPath_2), 
        ("processWaypoint_4", #["PathFindingLayerInterface", "WaypointBehaviorBase", "PathFindingLayerInterface", "int"], false, m_processWaypoint_4), 
        ("processWaypointTracked_2", #["PathFindingLayerInterface", "WaypointBehaviorBase"], false, m_processWaypointTracked_2), 
        ("processWaypointTrackedVisit_2", #["PathFindingLayerInterface", "GeographicMapCellPosition"], false, m_processWaypointTrackedVisit_2), 
        ("processWaypointTrackedWithoutProgress_2", #["PathFindingLayerInterface", "String"], false, m_processWaypointTrackedWithoutProgress_2), 
        ("wander_1", #["PathFindingLayerInterface"], false, m_wander_1), 
        ("targetDestroyed_1", #["PathFindingLayerInterface"], false, m_targetDestroyed_1), 
        ("processTargeting_3", #["PathFindingLayerInterface", "int", "int"], false, m_processTargeting_3), 
        ("processTargetingNonWayPoint_3", #["PathFindingLayerInterface", "int", "int"], false, m_processTargetingNonWayPoint_3), 
        ("removeWaypoint_4", #["PathFindingLayerInterface", "WaypointBehaviorBase", "PathFindingLayerInterface", "String"], false, m_removeWaypoint_4), 
        ("removeWaypointList_3", #["PathFindingLayerInterface", "WaypointBehaviorBase", "BasicArrayList"], false, m_removeWaypointList_3), 
        ("removeWaypointClear_1", #["PathFindingLayerInterface"], false, m_removeWaypointClear_1), 
        ("clearTarget_1", #["PathFindingLayerInterface"], false, m_clearTarget_1), 
        ("addWaypointFromUser_2", #["PathFindingLayerInterface", "PathFindingLayerInterface"], false, m_addWaypointFromUser_2), 
        ("targetMovedSoRetarget_1", #["PathFindingLayerInterface"], false, m_targetMovedSoRetarget_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_Waypoint2LogHelper


