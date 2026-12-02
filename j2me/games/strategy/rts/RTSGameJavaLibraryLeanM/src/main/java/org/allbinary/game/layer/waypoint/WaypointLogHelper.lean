-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.waypoint
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WaypointLogHelper

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "WaypointLogHelper" "instance" (<- JR.new "WaypointLogHelper" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "WaypointLogHelper" "instance")


def m_onWaypointEvent_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_advancedRTSGameLayer : JV := (JR.arg jargs 1)
    pure JV.null


def m_addWaypointFromBuilding_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_advancedRTSGameLayer : JV := (JR.arg jargs 1)
    pure JV.null


def m_addWaypointFromBuildingList_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_advancedRTSGameLayer : JV := (JR.arg jargs 1)
    let mut l_list : JV := (JR.arg jargs 2)
    pure JV.null


def m_insertWaypoint_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let mut l_rtsLayer : JV := (JR.arg jargs 2)
    let mut l_waypointName : JV := (JR.arg jargs 3)
    pure JV.null


def m_insertWaypointList_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let mut l_rtsLayer : JV := (JR.arg jargs 2)
    let mut l_waypointName : JV := (JR.arg jargs 3)
    let mut l_list : JV := (JR.arg jargs 4)
    pure JV.null


def m_setRandomGeographicMapCellHistoryList_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_pathsList : JV := (JR.arg jargs 1)
    pure JV.null


def m_moveAwayFromBuilding_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    pure JV.null


def m_needToMove_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_unitWaypointBehavior : JV := (JR.arg jargs 1)
    pure JV.null


def m_setRandomGeographicMapCellHistory_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    pure JV.null


def m_setCurrentPathGeographicMapCellPosition_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_existingCurrentPathGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let mut l_currentPathGeographicMapCellPosition : JV := (JR.arg jargs 2)
    pure JV.null


def m_setNextUnvisitedPathGeographicMapCellPosition_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_associatedAdvancedRTSGameLayer : JV := (JR.arg jargs 0)
    let mut l_existingNextUnvisitedPathGeographicMapCellPosition : JV := (JR.arg jargs 1)
    let mut l_nextUnvisitedPathGeographicMapCellPosition : JV := (JR.arg jargs 2)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "WaypointLogHelper",
    javaName := "org.allbinary.game.layer.waypoint.WaypointLogHelper",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("onWaypointEvent_2", #["PathFindingLayerInterface", "PathFindingLayerInterface"], false, m_onWaypointEvent_2), 
        ("addWaypointFromBuilding_2", #["PathFindingLayerInterface", "PathFindingLayerInterface"], false, m_addWaypointFromBuilding_2), 
        ("addWaypointFromBuildingList_3", #["PathFindingLayerInterface", "PathFindingLayerInterface", "BasicArrayList"], false, m_addWaypointFromBuildingList_3), 
        ("insertWaypoint_4", #["PathFindingLayerInterface", "int", "CollidableDestroyableDamageableLayer", "String"], false, m_insertWaypoint_4), 
        ("insertWaypointList_5", #["PathFindingLayerInterface", "int", "CollidableDestroyableDamageableLayer", "String", "BasicArrayList"], false, m_insertWaypointList_5), 
        ("setRandomGeographicMapCellHistoryList_2", #["PathFindingLayerInterface", "BasicArrayList"], false, m_setRandomGeographicMapCellHistoryList_2), 
        ("moveAwayFromBuilding_1", #["PathFindingLayerInterface"], false, m_moveAwayFromBuilding_1), 
        ("needToMove_2", #["PathFindingLayerInterface", "WaypointBehaviorBase"], false, m_needToMove_2), 
        ("setRandomGeographicMapCellHistory_1", #["PathFindingLayerInterface"], false, m_setRandomGeographicMapCellHistory_1), 
        ("setCurrentPathGeographicMapCellPosition_3", #["PathFindingLayerInterface", "GeographicMapCellPosition", "GeographicMapCellPosition"], false, m_setCurrentPathGeographicMapCellPosition_3), 
        ("setNextUnvisitedPathGeographicMapCellPosition_3", #["PathFindingLayerInterface", "GeographicMapCellPosition", "GeographicMapCellPosition"], false, m_setNextUnvisitedPathGeographicMapCellPosition_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WaypointLogHelper


