-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.waypoint
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_WaypointBase

def jfields (this : JV) : JM JV := do
    JR.setField this "connectedWaypointList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "allBinaryGameLayerManagerP" (<- JR.callStatic "AllBinaryGameLayerManager" "getNullInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "WaypointBase" "NULL_WAYPOINT_BASE" (<- JR.new "WaypointBase" #[(<- JR.callStatic "NoSound" "getInstance_0" #[])])
    pure JV.null


def m_getSound_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "sound")


def m_setAllBinaryGameLayerManager_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_allBinaryGameLayerManager : JV := (JR.arg jargs 0)
    JR.setField this "allBinaryGameLayerManagerP" l_allBinaryGameLayerManager
    pure JV.null


def m_getConnectedWaypointList_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "connectedWaypointList")


def m_onEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_eventObject : JV := (JR.arg jargs 0)
    let _ := (<- JR.callStatic "ForcedLogUtil" "log_2" #[(<- JR.getField (<- JR.callStatic "EventStrings" "getInstance_0" #[]) "PERFORMANCE_MESSAGE"), this])
    pure JV.null


def m_getPathFindingInfo_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_getPathsList_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    let mut l_pathFindingInfo : JV := (JR.arg jargs 1)
    let mut l_multipassState : JV := (JR.arg jargs 2)
    throw (<- JR.new "RuntimeException" #[])


def m_getPathsListRunnable_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_getPathsListFromCacheOnly_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_geographicMapCellPosition : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_visit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_unitLayer : JV := (JR.arg jargs 0)
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_getType_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 0))


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_sound : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "sound" l_sound
    pure this

initialize JR.registerClass {
    name := "WaypointBase",
    javaName := "org.allbinary.game.layer.waypoint.WaypointBase",
    super := "Object",
    interfaces := #["EventListenerInterface"],
    isInterface := false,
    fields := #[("connectedWaypointList", JV.null), ("sound", JV.null), ("allBinaryGameLayerManagerP", JV.null)],
    statics := #[("NULL_WAYPOINT_BASE", JV.null)],
    methods := #[
        ("getSound_0", #[], false, m_getSound_0), 
        ("setAllBinaryGameLayerManager_1", #["AllBinaryGameLayerManager"], false, m_setAllBinaryGameLayerManager_1), 
        ("getConnectedWaypointList_0", #[], false, m_getConnectedWaypointList_0), 
        ("onEvent_1", #["AllBinaryEventObject"], false, m_onEvent_1), 
        ("getPathFindingInfo_1", #["GeographicMapCellPosition"], false, m_getPathFindingInfo_1), 
        ("getPathsList_3", #["GeographicMapCellPosition", "PathFindingInfo", "MultipassState"], false, m_getPathsList_3), 
        ("getPathsListRunnable_1", #["GeographicMapCellPosition"], false, m_getPathsListRunnable_1), 
        ("getPathsListFromCacheOnly_1", #["GeographicMapCellPosition"], false, m_getPathsListFromCacheOnly_1), 
        ("visit_1", #["PathFindingLayerInterface"], false, m_visit_1), 
        ("reset_0", #[], false, m_reset_0), 
        ("getType_0", #[], false, m_getType_0), 
        ("jinit_1", #["Sound"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_WaypointBase


